#include <atomic>
#include <thread>
#include <vector>
#include <iostream>
#include <cassert>
#include <new>

class GameEntity {
public:
    int health;
    int damage;

    GameEntity(int h, int d) : health(h), damage(d) {}
    void printStats() const {
        std::cout << "Health: " << health << ", Damage: " << damage << "\n";
    }

    static void* operator new(std::size_t size);
    static void operator delete(void* ptr);
};

class LockFreePool {
private:
    struct FreeNode {
        FreeNode* next;
    };

    std::atomic<FreeNode*> globalFreeList;
    std::atomic<size_t> totalAllocated;

    static constexpr int LOCAL_CACHE_SIZE = 64;

    struct ThreadCache {
        FreeNode* localList = nullptr;
        int localCount = 0;
    };

    static thread_local ThreadCache cache;

public:
    LockFreePool() : globalFreeList(nullptr), totalAllocated(0) {}

    void* allocate() {
        if (cache.localList) {
            FreeNode* node = cache.localList;
            cache.localList = node->next;
            --cache.localCount;
            return reinterpret_cast<void*>(node);
        }

        refillLocalCache();
        return allocate(); // Jetzt mit lokalem Cache versuchen
    }

    void deallocate(void* ptr) {
        if (!ptr) return;

        FreeNode* node = reinterpret_cast<FreeNode*>(ptr);
        node->next = cache.localList;
        cache.localList = node;
        ++cache.localCount;

        if (cache.localCount >= LOCAL_CACHE_SIZE) {
            flushLocalCache();
        }
    }

    void cleanup() {
        FreeNode* node = globalFreeList.exchange(nullptr);
        while (node) {
            FreeNode* next = node->next;
            ::operator delete(node);
            node = next;
        }
    }

    size_t getAllocatedBlockCount() const {
        return totalAllocated.load();
    }

private:
    void refillLocalCache() {
        for (int i = 0; i < LOCAL_CACHE_SIZE / 2; ++i) {
            FreeNode* node = popGlobal();
            if (!node) {
                node = reinterpret_cast<FreeNode*>(::operator new(sizeof(GameEntity)));
                totalAllocated.fetch_add(1, std::memory_order_relaxed);
            }
            node->next = cache.localList;
            cache.localList = node;
            ++cache.localCount;
        }
    }

    void flushLocalCache() {
        while (cache.localList) {
            FreeNode* node = cache.localList;
            cache.localList = node->next;
            pushGlobal(node);
        }
        cache.localCount = 0;
    }

    void pushGlobal(FreeNode* node) {
        FreeNode* head = globalFreeList.load(std::memory_order_relaxed);
        do {
            node->next = head;
        } while (!globalFreeList.compare_exchange_weak(head, node, std::memory_order_release, std::memory_order_relaxed));
    }

    FreeNode* popGlobal() {
        FreeNode* head = globalFreeList.load(std::memory_order_acquire);
        while (head) {
            FreeNode* next = head->next;
            if (globalFreeList.compare_exchange_weak(head, next, std::memory_order_acq_rel)) {
                return head;
            }
        }
        return nullptr;
    }
};

thread_local LockFreePool::ThreadCache LockFreePool::cache;

static LockFreePool globalPool;

void* GameEntity::operator new(std::size_t) {
    return globalPool.allocate();
}

void GameEntity::operator delete(void* ptr) {
    globalPool.deallocate(ptr);
}

int main() {
    constexpr int numThreads = 4;
    constexpr int perThread = 100000;

    std::vector<std::thread> threads;

    for (int t = 0; t < numThreads; ++t) {
        threads.emplace_back([=] {
            std::vector<GameEntity*> vec;
            for (int i = 0; i < perThread; ++i) {
                vec.push_back(new GameEntity(100, 50));
            }
            for (auto* e : vec) delete e;
        });
    }

    for (auto& th : threads) th.join();

    std::cout << "Total blocks ever allocated: " << globalPool.getAllocatedBlockCount() << "\n";
    globalPool.cleanup();
}
