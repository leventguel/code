#include <iostream>
#include <vector>
#include <mutex>
#include <thread>
#include <functional>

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
      return;
    }

    expansionCount++;

    for (size_t i = 0; i < extraBlocks; ++i) {
      void* newBlock = ::operator new(sizeof(GameEntity));
      if (!newBlock) {
        throw std::runtime_error("Memory allocation failed.");
      }
      freeList.push_back(newBlock);
    }
  }

  void* allocate() {
    {
      std::lock_guard<std::mutex> lock(poolMutex);

      if (!freeList.empty()) {
        void* ptr = freeList.back();
        freeList.pop_back();
        return ptr;
      }
    }

    size_t threshold = std::max(initialCapacity / 4, freeList.size() / 3);
    size_t expansionSize = std::max(initialCapacity / 2, freeList.size() * 2);

    std::lock_guard<std::mutex> lock(poolMutex);
    if (freeList.size() < threshold && expansionCount < maxExpansions) {
      expandPool(expansionSize);
    } else if (expansionCount >= maxExpansions) {
      return nullptr;
    }

    if (freeList.empty()) {
      return nullptr;
    }

    void* ptr = freeList.back();
    freeList.pop_back();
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
      ::operator delete(block);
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


static void threadWorker(int id, int allocations) {
  (void)id; // Explicitly mark 'id' as used to suppress the warning
  
  std::vector<GameEntity*> entities;

  for (int i = 0; i < allocations; ++i) {
    GameEntity* entity = nullptr;
    int retryCount = 0;

    while (retryCount < 3) {
      entity = static_cast<GameEntity*>(entityPool.allocate());
      if (entity) break;

      std::this_thread::sleep_for(std::chrono::milliseconds(10));
      retryCount++;
    }

    if (!entity) {
      break;
    }

    entities.push_back(entity);
  }

  for (auto entity : entities) {
    delete entity;
  }
}


/*
// Round-Robin (rotating) allocation between threads
void threadWorker(int id, int allocations, int numThreads) {
    std::vector<GameEntity*> entities;

    for (int i = id; i < allocations; i += numThreads) {  // Round-robin allocation
        GameEntity* entity = static_cast<GameEntity*>(entityPool.allocate());
        if (!entity) break;
        entities.push_back(entity);
    }

    for (auto entity : entities) {
        delete entity;
    }
}
*/

void runMultiThreadedBenchmark(int numThreads, int allocationsPerThread) {
  std::vector<std::thread> threads;
  auto start = std::chrono::high_resolution_clock::now();

  for (int i = 0; i < numThreads; ++i) {
    threads.emplace_back(threadWorker, i, allocationsPerThread);
    //threads.emplace_back(threadWorker, i, allocationsPerThread, numThreads);
    //threads.emplace_back([=]() { threadWorker(i, allocationsPerThread, numThreads); });
    //threads.emplace_back(std::bind(threadWorker, i, allocationsPerThread, numThreads));
  }

  for (auto& thread : threads) {
    thread.join();
  }

  auto end = std::chrono::high_resolution_clock::now();
  std::chrono::duration<double> elapsed = end - start;

  std::cout << "Multi-threaded allocation benchmark completed in " << elapsed.count() << " seconds.\n";
}

//Benchmark
int main() {
  runMultiThreadedBenchmark(4, 1000);
  entityPool.cleanupPool();
  return 0;
}