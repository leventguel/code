#include <iostream>
#include <vector>
#include <mutex>
#include <thread>
#include <atomic>
#include <chrono>
#include <cstddef>
#include <cassert>
#include <new>

// ==== Umschaltbares Debugging ====
//#define DEBUG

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
  static EntityPool* instance;
  std::vector<void*> freeList;
  std::mutex poolMutex;
  std::mutex expansionMutex;
  size_t initialCapacity;
  std::atomic<size_t> expansionCount;
  // Beispiel für atomare Operationen
  std::atomic<size_t> allocatedBlocks;  // Zählt die zugewiesenen Blöcke

public:
  EntityPool(size_t capacity) : initialCapacity(capacity), expansionCount(0), allocatedBlocks(0) {
    expandPool(capacity * 2);
  }

  static EntityPool& getInstance(size_t capacity = 5) {
    if (!instance) {
      instance = new EntityPool(capacity);
    }
    return *instance;
  }

  void* allocate() {
    {
      if (!threadCache.empty()) {
        void* ptr = threadCache.back();
        threadCache.pop_back();
        allocatedBlocks.fetch_add(1, std::memory_order_relaxed); // Zähler erhöhen
        return ptr;
      }
    }

    {
      if (!freeList.empty()) {
        std::lock_guard<std::mutex> lock(poolMutex);
        void* ptr = freeList.back();
        freeList.pop_back();
        allocatedBlocks.fetch_add(1, std::memory_order_relaxed); // Zähler erhöhen
        return ptr;
      }
    }

    // Wenn Cache zu klein ist, hole extra Blöcke
    if (threadCache.size() < THREAD_CACHE_LIMIT) {
      void* ptr = ::operator new(sizeof(GameEntity), std::nothrow);
      if (ptr) {
        allocatedBlocks.fetch_add(1, std::memory_order_relaxed); // Zähler erhöhen
        return ptr;
      }
    }
        
    expandPool(initialCapacity / 2);

    for (int i = 0; i < 5; ++i) {
      {
        std::lock_guard<std::mutex> lock(poolMutex);
        if (!freeList.empty()) {
          void* ptr = freeList.back();
          freeList.pop_back();
          allocatedBlocks.fetch_add(1, std::memory_order_relaxed); // Zähler erhöhen
          return ptr;
        }
      }
      std::this_thread::sleep_for(std::chrono::microseconds(10 << i));
    }

    std::cerr << "[Warning] Pool exhausted, using fallback heap allocation.\n";
    allocatedBlocks.fetch_add(1, std::memory_order_relaxed); // Zähler erhöhen
    return ::operator new(sizeof(GameEntity), std::nothrow);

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

    DEBUG_LOG("Expanded pool by " << newSize << " blocks. Total expansions: " << expansionCount.load());
  }

  


  // Thread-spezifische Cache-Vorbereitung
  void initializeThreadCache() {
    size_t cacheSize = THREAD_CACHE_LIMIT / 2; // Dynamisch basierend auf Last
    for (size_t i = 0; i < cacheSize; ++i) {
      void *ptr = (this->allocate());
      if (ptr)
      threadCache.push_back(ptr);
    }
  }
  
  void deallocate(void* ptr) {

    if (!ptr) {
      std::cerr << "[Warning] Attempted to deallocate a null pointer!\n";
      return;
    }

    allocatedBlocks.fetch_sub(1, std::memory_order_relaxed); // Zähler verringern

    if (threadCache.size() < THREAD_CACHE_LIMIT) {
      threadCache.push_back(ptr);
      return;
    }
    
    std::lock_guard<std::mutex> lock(poolMutex);
    freeList.push_back(ptr);
  }

  // Weitere Methode zur Anzeige der zugewiesenen Blockzahl (optional)
  void printAllocatedBlocks() {
    std::cout << "Allocated blocks: " << allocatedBlocks.load() << std::endl;
  }

  bool cleanedUp = false;
  
  void cleanupPool() {
    std::lock_guard<std::mutex> lock(poolMutex);
    if (cleanedUp) return;
    
    while (!freeList.empty()) {
      void* block = freeList.back();
      freeList.pop_back();
      ::operator delete(block);
    }

    cleanedUp = true;

    DEBUG_LOG("Cleanup complete: Pool emptied.");
  }

  size_t getAllocatedBlockCount() const {
    return allocatedBlocks.load();
  }

  ~EntityPool() {
    cleanupPool();
  }
};


// Initialization of the static pointer
EntityPool* EntityPool::instance = nullptr;

void* GameEntity::operator new(size_t) {
  void* ptr = EntityPool::getInstance().allocate();
  if (!ptr) throw std::bad_alloc();
  return ptr;
}

void GameEntity::operator delete(void* ptr) {
  EntityPool::getInstance().deallocate(ptr);
}

static void threadWorker(int id, int allocations, int numThreads) {
  std::vector<GameEntity*> entities;

  for (int i = id; i < allocations; i += numThreads) {
    GameEntity* entity = static_cast<GameEntity*>(EntityPool::getInstance().allocate());
    if (!entity) {
      std::cerr << "[Warning] Thread " << id << " failed to allocate an entity!\n";
      break;
    }
    entities.push_back(entity);
  }

  for (auto entity : entities) {
    delete entity;
  }
}

void runMultiThreadedBenchmark(int numThreads, int allocationsPerThread) {
  std::vector<std::thread> threads;

  /*
  // Pre-fill thread-local caches old way
  for (int i = 0; i < numThreads; ++i) {
  std::thread([] {
  for (size_t j = 0; j < THREAD_CACHE_LIMIT / 2; ++j)
  threadCache.push_back(entityPool.allocate());
  }).join();
  }
  */


  // Pre-fill thread-local caches (mit Methode)
  for (int i = 0; i < numThreads; ++i) {
    std::thread([] {
      EntityPool::getInstance().initializeThreadCache();
    }).join();
  }


  auto start = std::chrono::high_resolution_clock::now();

  for (int i = 0; i < numThreads; ++i) {
    threads.emplace_back([=]() { threadWorker(i, allocationsPerThread, numThreads); });
  }

  for (auto& thread : threads) {
    thread.join();
  }

  auto end = std::chrono::high_resolution_clock::now();
  std::chrono::duration<double> elapsed = end - start;

  std::cout << "[Result] Multi-threaded allocation benchmark completed in " << elapsed.count() << " seconds.\n";
}

void logDebug(const std::string& message) {
#ifdef DEBUG
  auto now = std::chrono::system_clock::now();
  auto time = std::chrono::system_clock::to_time_t(now);
  std::cerr << "[" << std::put_time(std::localtime(&time), "%T") << "] "
            << "[Thread " << std::this_thread::get_id() << "] "
            << "[Debug] " << message << "\n";
#endif
}

void testSingleAllocation() {
  GameEntity* e = new GameEntity(100, 10);
  assert(e != nullptr);
  delete e;
}

int main() {

  std::cout.setf(std::ios::unitbuf);

  // single testing
  testSingleAllocation();
  std::cout << "Test passed.\n";
  
  int numThreads = 4;
  int allocationsPerThread = 1000;
  
  std::cout << "[Starting] Running multi-threaded memory pool benchmark...\n";
  runMultiThreadedBenchmark(numThreads, allocationsPerThread);

  EntityPool::getInstance().printAllocatedBlocks(); // Gibt die Anzahl der zugewiesenen Blöcke aus
  
  std::cout << "[Cleanup] Freeing allocated memory...\n";
  EntityPool::getInstance().cleanupPool();

  std::cout << "[Finished] Benchmark execution completed.\n";

  // Stress testing after normal tests
  std::cout << "[Starting] Running stress test...\n";
    
  for (int i = 0; i < 10; ++i) {
    runMultiThreadedBenchmark(8, 10000);  // z. B. 8 Threads, je 10.000 Allokationen
  }

  std::cout << "Allocated blocks: " << EntityPool::getInstance().getAllocatedBlockCount() << "\n";
  std::cout << "[Cleanup] Freeing allocated memory...\n";
  EntityPool::getInstance().cleanupPool();
  
  return 0;
}
