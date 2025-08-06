#include <iostream>
#include <atomic>
#include <vector>
#include <thread>
#include <chrono>
#include <memory>
#include <array>

constexpr size_t CACHE_LINE_SIZE = 64;
class alignas(CACHE_LINE_SIZE) GameEntity {
public:
    int health;
    int damage;

    GameEntity(int h, int d) : health(h), damage(d) {}
    void printStats() { std::cout << "Health: " << health << ", Damage: " << damage << std::endl; }

    static void* operator new(size_t size);
    static void operator delete(void* ptr);
};

// === Optimized Thread-Local Lock-Free Entity Pool ===
class LockFreeEntityPool {
private:
    static constexpr size_t BatchSize = 16; // Allocating in blocks of 16 objects
    std::atomic<void*> globalFreeList {nullptr};
    thread_local static std::vector<void*> threadFreeList; // Thread-local free list
    std::atomic<size_t> expansionCount {0};
    size_t maxExpansions = 50;

public:
    LockFreeEntityPool(size_t capacity) {
        expandPool(capacity);
    }

    void expandPool(size_t extraBlocks) {
        if (expansionCount.load(std::memory_order_acquire) >= maxExpansions) {
            return;
        }
        expansionCount.fetch_add(1, std::memory_order_release);

        for (size_t i = 0; i < extraBlocks; ++i) {
            void* newBlock = ::operator new(sizeof(GameEntity));

            void* oldHead = globalFreeList.load(std::memory_order_acquire);
            do {
                *(reinterpret_cast<void**>(newBlock)) = oldHead;
            } while (!globalFreeList.compare_exchange_weak(oldHead, newBlock, std::memory_order_release));
        }
    }

    void* allocate() {
        // Fast path: Use thread-local cache if available
        if (!threadFreeList.empty()) {
            void* ptr = threadFreeList.back();
            threadFreeList.pop_back();
            return ptr;
        }

        // Fallback: Fetch new batch from global pool
        void* oldHead = globalFreeList.load(std::memory_order_acquire);
        for (size_t i = 0; i < BatchSize; ++i) {
            if (!oldHead) break;
            void* next = *(reinterpret_cast<void**>(oldHead));
            threadFreeList.push_back(oldHead);
            if (i == BatchSize - 1) globalFreeList.compare_exchange_weak(oldHead, next, std::memory_order_release);
            oldHead = next;
        }

        // Allocate from the newly retrieved batch
        if (!threadFreeList.empty()) {
            void* ptr = threadFreeList.back();
            threadFreeList.pop_back();
            return ptr;
        }

        return nullptr;
    }

    void deallocate(void* ptr) {
        threadFreeList.push_back(ptr); // Return to thread-local free list
    }

    ~LockFreeEntityPool() {
        void* current = globalFreeList.load();
        while (current) {
            void* next = *(reinterpret_cast<void**>(current));
            ::operator delete(current);
            current = next;
        }
    }
};

// Thread-local storage for free lists
thread_local std::vector<void*> LockFreeEntityPool::threadFreeList;
LockFreeEntityPool entityPool(5);

void* GameEntity::operator new(size_t) { return entityPool.allocate(); }
void GameEntity::operator delete(void* ptr) { entityPool.deallocate(ptr); }

void runBenchmark(const std::string& poolType, int numThreads, int allocationsPerThread) {
    std::vector<std::thread> threads;
    auto start = std::chrono::high_resolution_clock::now();

    for (int i = 0; i < numThreads; ++i) {
        threads.emplace_back([&]() {
            for (int j = 0; j < allocationsPerThread; ++j) {
                void* entity = entityPool.allocate();
                if (entity) entityPool.deallocate(entity);
            }
        });
    }

    for (auto& thread : threads) {
        thread.join();
    }

    auto end = std::chrono::high_resolution_clock::now();
    std::chrono::duration<double> elapsed = end - start;

    std::cout << poolType << " benchmark completed in " << elapsed.count() << " seconds.\n";
}

int main() {
    int numThreads = 4;
    int allocationsPerThread = 1000;

    runBenchmark("Optimized Lock-Free Pool", numThreads, allocationsPerThread);

    return 0;
}