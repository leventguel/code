#include <iostream>
#include <vector>
#include <mutex>
#include <thread>
#include <atomic>
#include <chrono>

class GameEntity {
public:
    int health;
    int damage;
    
    GameEntity(int h, int d) : health(h), damage(d) {}
    void printStats() { std::cout << "Health: " << health << ", Damage: " << damage << std::endl; }

    static void* operator new(size_t size);
    static void operator delete(void* ptr);
};

// Dynamic Memory Pool with Adaptive Resizing and Fallback Allocation
class EntityPool {
private:
    std::vector<void*> freeList;
    std::mutex poolMutex;
    std::mutex expansionMutex;
    size_t initialCapacity;
    std::atomic<size_t> expansionCount{0};

public:
    EntityPool(size_t capacity) : initialCapacity(capacity) {
        expandPool(capacity);
    }

    void expandPool(size_t extraBlocks) {
        std::lock_guard<std::mutex> expansionLock(expansionMutex);

        expansionCount++;
        size_t newSize = std::max(initialCapacity, extraBlocks * 2);  // Exponential growth

        for (size_t i = 0; i < newSize; ++i) {
            void* newBlock = ::operator new(sizeof(GameEntity), std::nothrow);
            if (!newBlock) {
                std::cerr << "[Error] Memory allocation failed during expansion!\n";
                return;  // Stop expansion if allocation fails
            }
            freeList.push_back(newBlock);
        }

        std::cerr << "[Debug] Expanded pool by " << newSize << " blocks. Total expansions: " << expansionCount.load() << "\n";
    }

    void* allocate() {
        {
            std::lock_guard<std::mutex> lock(poolMutex);
            if (!freeList.empty()) {
                void* ptr = freeList.back();
                freeList.pop_back();
                return ptr;
            }
        }

        expandPool(initialCapacity / 2);

        {
            std::lock_guard<std::mutex> lock(poolMutex);
            if (!freeList.empty()) {
                void* ptr = freeList.back();
                freeList.pop_back();
                return ptr;
            }
        }

        // Fallback: Allocate from the heap temporarily
        std::cerr << "[Warning] Pool exhausted, using fallback heap allocation.\n";
        return ::operator new(sizeof(GameEntity), std::nothrow);
    }

    void deallocate(void* ptr) {
        if (!ptr) {
            std::cerr << "[Warning] Attempted to deallocate a null pointer!\n";
            return;
        }

        std::lock_guard<std::mutex> lock(poolMutex);
        freeList.push_back(ptr);
    }

    void cleanupPool() {
        std::lock_guard<std::mutex> lock(poolMutex);
        while (!freeList.empty()) {
            void* block = freeList.back();
            freeList.pop_back();
            ::operator delete(block);
        }

        std::cerr << "[Debug] Cleanup complete: Pool emptied.\n";
    }

    ~EntityPool() {
        cleanupPool();
    }
};

// Global dynamic pool instance with **initial capacity of 5**
EntityPool entityPool(5);

void* GameEntity::operator new(size_t) {
    void* ptr = entityPool.allocate();
    if (!ptr) {
        throw std::bad_alloc();
    }
    return ptr;
}

void GameEntity::operator delete(void* ptr) {
    entityPool.deallocate(ptr);
}

// Multi-threaded allocation benchmark
static void threadWorker(int id, int allocations, int numThreads) {
    std::vector<GameEntity*> entities;

    for (int i = id; i < allocations; i += numThreads) {
        GameEntity* entity = static_cast<GameEntity*>(entityPool.allocate());
        if (!entity) {
            std::cerr << "[Warning] Thread " << id << " failed to allocate an entity!\n";
            break;
        }
        entities.push_back(entity);
    }

    for (auto entity : entities) {
        delete entity;
    }
}

void runMultiThreadedBenchmark(int numThreads, int allocationsPerThread) {
    std::vector<std::thread> threads;
    auto start = std::chrono::high_resolution_clock::now();

    for (int i = 0; i < numThreads; ++i) {
        threads.emplace_back([=]() { threadWorker(i, allocationsPerThread, numThreads); });
    }

    for (auto& thread : threads) {
        thread.join();
    }

    auto end = std::chrono::high_resolution_clock::now();
    std::chrono::duration<double> elapsed = end - start;

    std::cout << "[Result] Multi-threaded allocation benchmark completed in " << elapsed.count() << " seconds.\n";
}

int main() {
    int numThreads = 4;
    int allocationsPerThread = 1000;

    std::cout << "[Starting] Running multi-threaded memory pool benchmark...\n";
    runMultiThreadedBenchmark(numThreads, allocationsPerThread);

    std::cout << "[Cleanup] Freeing allocated memory...\n";
    entityPool.cleanupPool();

    std::cout << "[Finished] Benchmark execution completed.\n";
    return 0;
}