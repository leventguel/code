#include <iostream>
#include <vector>
#include <mutex>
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

// Dynamic Memory Pool
class EntityPool {
private:
  std::vector<void*> freeList;
  std::mutex poolMutex;       // Mutex for allocations
  std::mutex expansionMutex;  // Dedicated mutex for expansion
  size_t initialCapacity;

  size_t maxExpansions = 10;  // Limit to 10 expansions
  std::atomic<size_t> expansionCount{0}; // Thread-safe counter for expansions

public:
  EntityPool(size_t capacity) : initialCapacity(capacity) {
    expandPool(capacity);
  }

  void expandPool(size_t extraBlocks) {
    std::lock_guard<std::mutex> expansionLock(expansionMutex); // 🔒 Separate expansion lock

    if (expansionCount >= maxExpansions) {
      std::cerr << "Expansion limit reached! Unable to allocate more memory.\n";
      throw std::runtime_error("Expansion limit exceeded.");  // Exception instead of exit
    }

    std::cout << "Entering expandPool() function...\n";
    expansionCount++;

    std::cout << "Free list size BEFORE expansion: " << freeList.size() << "\n";
    std::cout << "Requested extraBlocks: " << extraBlocks << "\n";

    if (extraBlocks == 0) {
      throw std::invalid_argument("Expansion requested with zero size.");
    }

    std::cout << "Expanding pool by " << extraBlocks << " objects...\n";

    size_t addedBlocks = 0;
    for (size_t i = 0; i < extraBlocks; ++i) {
      void* newBlock = ::operator new(sizeof(GameEntity));

      if (!newBlock) {
        throw std::runtime_error("Memory allocation failed.");
      }

      freeList.push_back(newBlock);
      addedBlocks++;
      std::cout << "Added new block " << addedBlocks << " to pool\n";
    }

    std::cout << "Free list size AFTER expansion: " << freeList.size() << "\n";
    std::cout << "Expansion process completed.\n";
  }
  
  void logThread(const std::string& message) {
    std::cout << "[Thread " << std::this_thread::get_id() << "] " << message << std::endl;
  }
  
  void* allocate() {
    {
      std::lock_guard<std::mutex> lock(poolMutex);
      logThread("Checking freeList size BEFORE allocation: " + std::to_string(freeList.size()));

      if (!freeList.empty()) {
        void* ptr = freeList.back();
        freeList.pop_back();
        std::cout << "Allocated memory from pool\n";
        return ptr;
      }
    } // 🔓 Mutex unlocked before expansion

    // ✅ Smarter Expansion: Adjust the threshold dynamically
    size_t threshold = std::max(initialCapacity / 5, freeList.size() / 2); // Adaptive threshold
    size_t expansionSize = std::max(initialCapacity / 2, freeList.size() * 2); // Dynamic expansion size
    
    std::lock_guard<std::mutex> lock(poolMutex);  // 🔒 Re-lock after expansion decision
    if (freeList.size() < threshold && expansionCount < maxExpansions) {  
      std::cout << "Memory pool low - dynamically expanding by " << expansionSize << " objects!\n";
      expandPool(expansionSize);
    } else if (expansionCount >= maxExpansions) {
      std::cerr << "Expansion limit reached! No more memory can be allocated.\n";
      throw std::runtime_error("Expansion limit exceeded");
    }

    if (freeList.empty()) {
      std::cerr << "Fatal Error: No memory available despite expansion!\n";
      std::exit(EXIT_FAILURE);
    }

    void* ptr = freeList.back();
    freeList.pop_back();
    std::cout << "Allocated memory from pool\n";
    return ptr;
  }
  
  void deallocate(void* ptr) {
    std::lock_guard<std::mutex> lock(poolMutex);
    freeList.push_back(ptr);
  }

  void cleanupPool() {
    std::lock_guard<std::mutex> lock(poolMutex);
    while (!freeList.empty()) {
      void* block = freeList.back();
      freeList.pop_back();
      ::operator delete(block); // Free memory properly
    }
  }

  ~EntityPool() {
    for (void* ptr : freeList) ::operator delete(ptr);
  }

};

// Global dynamic pool instance with **initial capacity of 5**
EntityPool entityPool(5);

void* GameEntity::operator new(size_t) { return entityPool.allocate(); }
void GameEntity::operator delete(void* ptr) { entityPool.deallocate(ptr); }

// Example Usage
int main() {
  std::vector<GameEntity*> entities;

  // 🔥 Creating 10 entities, exceeding the initial pool size of 5
  int i;
  for (i = 0; i < 10; ++i) {
    entities.push_back(new GameEntity(100 + i, 50 + i));
    entities.back()->printStats();
  }

  // Cleanup
  for (auto e : entities) delete e;

  entityPool.cleanupPool();
  return 0;
}