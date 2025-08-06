#include <iostream>
#include <vector>

class GameEntity {
public:
    int health;
    int damage;

    GameEntity(int h, int d) : health(h), damage(d) {}
    void printStats() { std::cout << "Health: " << health << ", Damage: " << damage << std::endl; }

    static void* operator new(size_t size);
    static void operator delete(void* ptr);
};

// Memory Pool for GameEntity
class EntityPool {
private:
    std::vector<void*> freeList;

public:
    EntityPool(size_t capacity) {
        for (size_t i = 0; i < capacity; ++i)
            freeList.push_back(::operator new(sizeof(GameEntity))); // Preallocate memory
    }

    ~EntityPool() {
        for (void* ptr : freeList) ::operator delete(ptr);
    }

    void* allocate() {
        if (freeList.empty()) return nullptr;
        void* ptr = freeList.back();
        freeList.pop_back();
        return ptr;
    }

    void deallocate(void* ptr) { freeList.push_back(ptr); }
};

// Global pool instance
EntityPool entityPool(5);

void* GameEntity::operator new(size_t size) { return entityPool.allocate(); }
void GameEntity::operator delete(void* ptr) { entityPool.deallocate(ptr); }

// Example Usage
int main() {
    GameEntity* e1 = new GameEntity(100, 50);
    e1->printStats();
    delete e1;

    return 0;
}