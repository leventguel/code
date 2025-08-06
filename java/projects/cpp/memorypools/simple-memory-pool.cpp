#include <iostream>

class MemoryPool {
private:
    struct Block { Block* next; };  // A simple linked list structure
    Block* freeList;
    char* memory;

public:
    MemoryPool(size_t blockSize, size_t numBlocks) {
        memory = new char[blockSize * numBlocks];
        freeList = reinterpret_cast<Block*>(memory);

        Block* current = freeList;
        for (size_t i = 1; i < numBlocks; ++i) {
            current->next = reinterpret_cast<Block*>(memory + i * blockSize);
            current = current->next;
        }
        current->next = nullptr;
    }

    void* allocate() {
        if (!freeList) return nullptr; // No available memory
        Block* block = freeList;
        freeList = freeList->next;
        return block;
    }

    void deallocate(void* ptr) {
        Block* block = reinterpret_cast<Block*>(ptr);
        block->next = freeList;
        freeList = block;
    }

    ~MemoryPool() { delete[] memory; }
};

// Example Usage
int main() {
    MemoryPool pool(sizeof(int), 10); // Pool for 10 integers
    int* num = static_cast<int*>(pool.allocate());
    *num = 42;
    std::cout << "Number: " << *num << std::endl;
    pool.deallocate(num);
    return 0;
}