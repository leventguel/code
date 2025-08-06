#include <iostream>
#include <vector>
#include <thread>
#include <mutex>

class GameEntity {
public:
    int health;
    int damage;

    GameEntity(int h, int d) : health(h), damage(d) {}
    void printStats() { std::lock_guard<std::mutex> lock(outputMutex); 
        std::cout << "Health: " << health << ", Damage: " << damage << std::endl; }

    static void* operator new(size_t size);
    static void operator delete(void* ptr);

private: 
    static std::mutex outputMutex;
};


// Thread-Safe Memory Pool for GameEntity
class EntityPool {
private:
    std::vector<void*> freeList;
    std::mutex poolMutex;  // 🔒 Mutex for safe multi-threaded access

public:
    EntityPool(size_t capacity) {
        for (size_t i = 0; i < capacity; ++i)
            freeList.push_back(::operator new(sizeof(GameEntity))); // Preallocate memory
    }

    ~EntityPool() {
        for (void* ptr : freeList) ::operator delete(ptr);
    }

    void* allocate() {
        std::lock_guard<std::mutex> lock(poolMutex); // 🔒 Lock before accessing
        if (freeList.empty()) return nullptr;
        void* ptr = freeList.back();
        freeList.pop_back();
        return ptr;
    }

    void deallocate(void* ptr) {
        std::lock_guard<std::mutex> lock(poolMutex); // 🔒 Lock before modifying
        freeList.push_back(ptr);
    }
};

std::mutex GameEntity::outputMutex; // Static mutex for thread-safe output

// Global pool instance
EntityPool entityPool(5);

void* GameEntity::operator new(size_t size) {
    (void) size; 
    void *ptr = entityPool.allocate();
    if (!ptr) throw std::bad_alloc();
    return ptr; 
}

void GameEntity::operator delete(void* ptr) { 
    entityPool.deallocate(ptr); 
}

// Example Usage: Multi-threaded allocation
void threadTask(int id) {
    GameEntity* e = new GameEntity(100 + id, 50 + id);
    e->printStats();
    delete e;
}

int main() {
    std::cout.setf(std::ios::unitbuf); // Flush automatisch

    std::thread t1(threadTask, 1);
    std::thread t2(threadTask, 2);
    std::thread t3(threadTask, 3);

    t1.join();
    t2.join();
    t3.join();

    return 0;
}