#include <atomic>
#include <iostream>
#include <thread>
#include <vector>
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

    std::atomic<FreeNode*> head;
    std::atomic<size_t> totalAllocated;

public:
    LockFreePool() : head(nullptr), totalAllocated(0) {}

    void* allocate() {
        FreeNode* node = head.load(std::memory_order_acquire);

        while (node) {
            FreeNode* next = node->next;
            if (head.compare_exchange_weak(node, next, std::memory_order_acq_rel)) {
                return reinterpret_cast<void*>(node);
            }
        }

        // Kein freier Block vorhanden – neu allokieren
        totalAllocated.fetch_add(1, std::memory_order_relaxed);
        return ::operator new(sizeof(GameEntity));
    }

    void deallocate(void* ptr) {
        if (!ptr) return;

        FreeNode* node = reinterpret_cast<FreeNode*>(ptr);
        FreeNode* oldHead = head.load(std::memory_order_relaxed);

        do {
            node->next = oldHead;
        } while (!head.compare_exchange_weak(oldHead, node, std::memory_order_release, std::memory_order_relaxed));
    }

    size_t getAllocatedBlockCount() const {
        return totalAllocated.load();
    }

    void cleanup() {
        FreeNode* node = head.load();
        while (node) {
            FreeNode* next = node->next;
            ::operator delete(node);
            node = next;
        }
        head.store(nullptr);
    }
};

static LockFreePool globalPool;

void* GameEntity::operator new(std::size_t) {
    void* ptr = globalPool.allocate();
    if (!ptr) throw std::bad_alloc();
    return ptr;
}

void GameEntity::operator delete(void* ptr) {
    globalPool.deallocate(ptr);
}

int main() {
    constexpr int numThreads = 4;
    constexpr int perThread = 10000;

    std::vector<std::thread> threads;

    for (int t = 0; t < numThreads; ++t) {
        threads.emplace_back([=] {
            std::vector<GameEntity*> vec;
            for (int i = 0; i < perThread; ++i) {
                auto* e = new GameEntity(100, 50);
                vec.push_back(e);
            }
            for (auto* e : vec) delete e;
        });
    }

    for (auto& th : threads) th.join();

    std::cout << "Total allocated blocks: " << globalPool.getAllocatedBlockCount() << "\n";
    globalPool.cleanup();
    return 0;
}
