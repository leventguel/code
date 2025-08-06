#include <iostream>
#include <atomic>
#include <vector>
#include <mutex>
#include <thread>
#include <chrono>

// === GameEntity Class ===
class GameEntity {
public:
    int health;
    int damage;
    
    GameEntity(int h, int d) : health(h), damage(d) {}
    void printStats() { std::cout << "Health: " << health << ", Damage: " << damage << std::endl; }

    static void* operator new(size_t size);
    static void operator delete(void* ptr);
};

// === Mutex-Based EntityPool ===
class MutexEntityPool {
private:
    std::vector<void*> freeList;
    std::mutex poolMutex;
    std::mutex expansionMutex;
    size_t initialCapacity;
    size_t maxExpansions = 50;
    std::atomic<size_t> expansionCount{0};

public:
    MutexEntityPool(size_t capacity) : initialCapacity(capacity) {
        expandPool(capacity);
    }

    void expandPool(size_t extraBlocks) {
        std::lock_guard<std::mutex> expansionLock(expansionMutex);
        if (expansionCount >= maxExpansions) return;
        expansionCount++;

        for (size_t i = 0; i < extraBlocks; ++i) {
            void* newBlock = ::operator new(sizeof(GameEntity));
            freeList.push_back(newBlock);
        }
    }

    void* allocate() {
        std::lock_guard<std::mutex> lock(poolMutex);
        if (!freeList.empty()) {
            void* ptr = freeList.back();
            freeList.pop_back();
            return ptr;
        }

        expandPool(initialCapacity / 2);
        return freeList.empty() ? nullptr : freeList.back();
    }

    void deallocate(void* ptr) {
        std::lock_guard<std::mutex> lock(poolMutex);
        freeList.push_back(ptr);
    }

    ~MutexEntityPool() {
        for (void* ptr : freeList) ::operator delete(ptr);
    }
};

// === Lock-Free EntityPool Using std::atomic<void*> ===
class LockFreeEntityPool {
private:
    std::atomic<void*> freeList {nullptr};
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

            void* oldHead = freeList.load(std::memory_order_acquire);
            do {
                *(reinterpret_cast<void**>(newBlock)) = oldHead;
            } while (!freeList.compare_exchange_weak(oldHead, newBlock, std::memory_order_release));
        }
    }

    void* allocate() {
        void* oldHead = freeList.load(std::memory_order_acquire);
        while (oldHead) {
            void* next = *(reinterpret_cast<void**>(oldHead));
            if (freeList.compare_exchange_weak(oldHead, next, std::memory_order_release)) {
                return oldHead;
            }
        }
        return nullptr;
    }

    void deallocate(void* ptr) {
        void* oldHead = freeList.load(std::memory_order_acquire);
        do {
            *(reinterpret_cast<void**>(ptr)) = oldHead;
        } while (!freeList.compare_exchange_weak(oldHead, ptr, std::memory_order_release));
    }

    ~LockFreeEntityPool() {
        void* current = freeList.load();
        while (current) {
            void* next = *(reinterpret_cast<void**>(current));
            ::operator delete(current);
            current = next;
        }
    }
};

// Global Pools
MutexEntityPool mutexPool(5);
LockFreeEntityPool lockFreePool(5);

void* GameEntity::operator new(size_t) { return lockFreePool.allocate(); }
void GameEntity::operator delete(void* ptr) { lockFreePool.deallocate(ptr); }

void runBenchmark(const std::string& poolType, auto& pool, int numThreads, int allocationsPerThread) {
    std::vector<std::thread> threads;
    auto start = std::chrono::high_resolution_clock::now();

    for (int i = 0; i < numThreads; ++i) {
        threads.emplace_back([&]() {
            for (int j = 0; j < allocationsPerThread; ++j) {
                void* entity = pool.allocate();
                if (entity) pool.deallocate(entity);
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

    runBenchmark("Mutex-Based Pool", mutexPool, numThreads, allocationsPerThread);
    runBenchmark("Lock-Free Pool", lockFreePool, numThreads, allocationsPerThread);

    return 0;
}