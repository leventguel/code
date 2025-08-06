#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>

class GameEntity {
public:
    int health;
    int damage;
    bool deleted = false; // Track deletion status

    GameEntity(int h, int d) : health(h), damage(d) {}

    void printStats() {
        std::scoped_lock lock(entityPool.getMutex(), outputMutex); // Ensuring thread-safe console output
        std::cout << "Health: " << health << ", Damage: " << damage << std::endl;
    }

    static void* operator new(size_t size);
    static void operator delete(void* ptr);

private:
    static std::mutex outputMutex; // Thread-safe output
};

// Thread-Safe Memory Pool
class EntityPool {
private:
    std::vector<void*> freeList;
    std::mutex poolMutex;

public:
    EntityPool(size_t initial_capacity) {
        for (size_t i = 0; i < initial_capacity; ++i)
            freeList.push_back(::operator new(sizeof(GameEntity)));
    }

    ~EntityPool() {
        for (void* ptr : freeList) ::operator delete(ptr);
    }

    void* allocate() {
        std::scoped_lock lock(entityPool.getMutex(), poolMutex);
        if (freeList.empty()) {
            return ::operator new(sizeof(GameEntity)); // Dynamically allocate if the pool runs out
        }
        void* ptr = freeList.back();
        freeList.pop_back();
        return ptr;
    }

    void deallocate(void* ptr) {
        std::scoped_lock lock(entityPool.getMutex(), poolMutex);
        freeList.push_back(ptr);
    }

    std::mutex& EntityPool::getMutex() { return poolMutex; }
};

// Global pool instance
EntityPool entityPool(5);

std::mutex GameEntity::outputMutex; // Static mutex for thread-safe output

void* GameEntity::operator new(size_t size) {
    void* ptr = entityPool.allocate();
    if (!ptr) throw std::bad_alloc(); // Fail safely
    return ptr;
}

void GameEntity::operator delete(void* ptr) {
    GameEntity* entity = static_cast<GameEntity*>(ptr);
    
    if (entity->deleted) {
        throw std::runtime_error("Double deletion detected!");
    }
    
    entity->deleted = true; // Mark as deleted
    entityPool.deallocate(ptr);

}

// Example Usage: Multi-threaded allocation
void threadTask(int id) {
    GameEntity* e = new GameEntity(100 + id, 50 + id);
    e->printStats();
    delete e;
}

int main() {
    std::thread t1(threadTask, 1);
    std::thread t2(threadTask, 2);
    std::thread t3(threadTask, 3);

    t1.join();
    t2.join();
    t3.join();

    return 0;
}