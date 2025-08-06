#include <iostream>
#include <vector>
#include <mutex>
#include <thread>
#include <cassert>

class GameEntity {
public:
    int health;
    int damage;
    
    GameEntity(int h, int d) : health(h), damage(d) {}
    void printStats() { std::cout << "Health: " << health << ", Damage: " << damage << std::endl; }

    static void* operator new(size_t size);
    static void operator delete(void* ptr);
};

// Dynamic Memory Pool with Safety Checks
class EntityPool {
private:
    std::vector<void*> freeList;
    std::mutex poolMutex;
    std::mutex expansionMutex;
    size_t initialCapacity;
    size_t maxExpansions = 50;
    std::atomic<size_t> expansionCount{0};

public:
    EntityPool(size_t capacity) : initialCapacity(capacity) {
        expandPool(capacity);
    }

    void expandPool(size_t extraBlocks) {
        std::lock_guard<std::mutex> expansionLock(expansionMutex);
        if (expansionCount >= maxExpansions) {
            std::cerr << "[Warning] Max expansions reached. No further expansion allowed.\n";
            return;
        }

        expansionCount++;

        for (size_t i = 0; i < extraBlocks; ++i) {
            void* newBlock = ::operator new(sizeof(GameEntity), std::nothrow);
            if (!newBlock) {
                std::cerr << "[Error] Memory allocation failed during expansion!\n";
                return; // Exit loop safely
            }
            freeList.push_back(newBlock);
        }

        std::cerr << "[Debug] Expanded pool by " << extraBlocks << " blocks. Total expansions: " << expansionCount << "\n";
    }

    void* allocate() {
        {
            std::lock_guard<std::mutex> lock(poolMutex);

            if (!freeList.empty()) {
                void* ptr = freeList.back();
                freeList.pop_back();

                assert(ptr != nullptr && "[Error] Allocated null pointer from pool!");
                return ptr;
            }
        }

        size_t threshold = std::max(initialCapacity / 4, freeList.size() / 3);
        size_t expansionSize = std::max(initialCapacity / 2, freeList.size() * 2);

        std::lock_guard<std::mutex> lock(poolMutex);
        if (freeList.size() < threshold && expansionCount < maxExpansions) {
            expandPool(expansionSize);
        } else if (expansionCount >= maxExpansions) {
            std::cerr << "[Warning] Allocation failed: Expansion limit reached.\n";
            return nullptr;
        }

        if (freeList.empty()) {
            std::cerr << "[Error] Allocation failed: No available memory blocks.\n";
            return nullptr;
        }

        void* ptr = freeList.back();
        freeList.pop_back();

        assert(ptr != nullptr && "[Error] Allocated null pointer after expansion!");
        return ptr;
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

            if (!block) {
                std::cerr << "[Error] Attempted to delete a null block!\n";
                continue;
            }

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
        throw std::bad_alloc(); // Prevent invalid allocations
    }
    return ptr;
}

void GameEntity::operator delete(void* ptr) {
    entityPool.deallocate(ptr);
}

// Multi-threaded allocation benchmark with debug logs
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