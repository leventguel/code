#include <iostream>
#include <atomic>
#include <thread>

class GameEntity {
public:
    int health;
    int damage;

    GameEntity(int h, int d) : health(h), damage(d) {}
    void printStats() { std::cout << "Health: " << health << ", Damage: " << damage << std::endl; }

    static void* operator new(size_t size);
    static void operator delete(void* ptr);
};

// Lock-free Entity Pool
class EntityPool {
private:
    std::atomic<void*> freeList {nullptr};
    std::atomic<size_t> expansionCount {0};
    size_t initialCapacity;
    size_t maxExpansions = 50;

public:
    EntityPool(size_t capacity) : initialCapacity(capacity) {
        expandPool(capacity);
    }

    void expandPool(size_t extraBlocks) {
        if (expansionCount.load(std::memory_order_acquire) >= maxExpansions) {
            return;
        }
        expansionCount.fetch_add(1, std::memory_order_release);

        for (size_t i = 0; i < extraBlocks; ++i) {
            void* newBlock = ::operator new(sizeof(GameEntity));

            // Lock-free push using CAS (Compare-And-Swap)
            void* oldHead = freeList.load(std::memory_order_acquire);
            do {
                *(reinterpret_cast<void**>(newBlock)) = oldHead;
            } while (!freeList.compare_exchange_weak(oldHead, newBlock, std::memory_order_release));
        }
    }

    void* allocate() {
        void* oldHead = freeList.load(std::memory_order_acquire);
        while (oldHead != nullptr) {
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

    ~EntityPool() {
        void* current = freeList.load();
        while (current) {
            void* next = *(reinterpret_cast<void**>(current));
            ::operator delete(current);
            current = next;
        }
    }
};

// Global lock-free pool
EntityPool entityPool(5);

void* GameEntity::operator new(size_t) { return entityPool.allocate(); }
void GameEntity::operator delete(void* ptr) { entityPool.deallocate(ptr); }

int main() {
    GameEntity* e1 = new GameEntity(100, 10);
    e1->printStats();
    delete e1;

    return 0;
}