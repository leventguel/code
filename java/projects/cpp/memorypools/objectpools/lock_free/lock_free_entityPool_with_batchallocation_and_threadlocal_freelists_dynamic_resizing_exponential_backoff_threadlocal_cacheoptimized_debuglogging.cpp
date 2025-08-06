#include <iostream>
#include <vector>
#include <mutex>
#include <thread>
#include <atomic>
#include <chrono>
#include <new>

// ==== Umschaltbares Debugging ====
#define DEBUG  // Auskommentieren, um Logs zu deaktivieren

#ifdef DEBUG
    #define DEBUG_LOG(msg) std::cerr << "[Debug] " << msg << "\n"
#else
    #define DEBUG_LOG(msg)
#endif

constexpr size_t THREAD_CACHE_LIMIT = 16;
thread_local std::vector<void*> threadCache;

class alignas(64) GameEntity {
public:
    int health;
    int damage;

    GameEntity(int h, int d) : health(h), damage(d) {}
    void printStats() { std::cout << "Health: " << health << ", Damage: " << damage << std::endl; }

    static void* operator new(size_t size);
    static void operator delete(void* ptr);
};

class EntityPool {
private:
    std::vector<void*> freeList;
    std::mutex poolMutex;
    std::mutex expansionMutex;
    size_t initialCapacity;
    std::atomic<size_t> expansionCount{0};

public:
    EntityPool(size_t capacity) : initialCapacity(capacity) {
        expandPool(capacity * 2);  // Preemptive Batch Expansion
    }

    void expandPool(size_t extraBlocks) {
        std::lock_guard<std::mutex> expansionLock(expansionMutex);
        expansionCount++;

        size_t newSize = std::max(initialCapacity, extraBlocks * 2);

        for (size_t i = 0; i < newSize; ++i) {
            void* newBlock = ::operator new(sizeof(GameEntity), std::nothrow);
            if (!newBlock) {
                std::cerr << "[Error] Memory allocation failed during expansion!\n";
                return;
            }
            freeList.push_back(newBlock);
        }

        DEBUG_LOG("Expanded pool by_
