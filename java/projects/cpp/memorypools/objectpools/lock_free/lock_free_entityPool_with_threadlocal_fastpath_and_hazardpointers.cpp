#include <iostream>
#include <vector>
#include <atomic>
#include <thread>
#include <memory>
#include <mutex>
#include <cassert>
#include <chrono>

std::mutex coutMutex;  // Mutex to protect std::cout

class HazardPointer {
public:
    std::atomic<void*> pointer{nullptr}; // Atomic pointer

    HazardPointer() = default;

    HazardPointer(HazardPointer&& other) noexcept {
        pointer.store(other.pointer.load(std::memory_order_relaxed), std::memory_order_relaxed);
        other.pointer.store(nullptr, std::memory_order_relaxed);
    }

    HazardPointer& operator=(HazardPointer&& other) noexcept {
        if (this != &other) {
            pointer.store(other.pointer.load(std::memory_order_relaxed), std::memory_order_relaxed);
            other.pointer.store(nullptr, std::memory_order_relaxed);
        }
        return *this;
    }

    void set(void* ptr) {
        pointer.store(ptr, std::memory_order_relaxed);
    }

    void* get() const {
        return pointer.load(std::memory_order_relaxed);
    }
};

class EntityPool {
public:
    std::vector<HazardPointer> hazardPointers;

    EntityPool() {
        hazardPointers.resize(std::thread::hardware_concurrency());
    }

    void deallocate(void* ptr, std::chrono::high_resolution_clock::time_point& startTime) {
        auto startDealloc = std::chrono::high_resolution_clock::now();

        size_t threadId = std::hash<std::thread::id>{}(std::this_thread::get_id()) % hazardPointers.size();
        
        hazardPointers[threadId].set(ptr);

        std::this_thread::sleep_for(std::chrono::milliseconds(100));

        hazardPointers[threadId].set(nullptr);

        auto endDealloc = std::chrono::high_resolution_clock::now();
        auto durationDealloc = std::chrono::duration_cast<std::chrono::milliseconds>(endDealloc - startDealloc);
        auto durationTotal = std::chrono::duration_cast<std::chrono::milliseconds>(endDealloc - startTime);

        // Lock the mutex to safely output to std::cout
        std::lock_guard<std::mutex> lock(coutMutex);
        std::cout << "Deallocation took: " << durationDealloc.count() << " ms\n";
        std::cout << "Total time elapsed so far: " << durationTotal.count() << " ms\n";
    }
};

void testEntityPool(EntityPool& pool, void* sampleObj, std::chrono::high_resolution_clock::time_point& startTime) {
    pool.deallocate(sampleObj, startTime);
}

int main() {
    auto startTime = std::chrono::high_resolution_clock::now();
    
    EntityPool pool;

    void* sampleObj = malloc(100); 

    std::vector<std::thread> threads;
    for (int i = 0; i < 10; ++i) {
        threads.push_back(std::thread(testEntityPool, std::ref(pool), sampleObj, std::ref(startTime)));
    }

    for (auto& t : threads) {
        t.join();
    }

    free(sampleObj);

    auto endTime = std::chrono::high_resolution_clock::now();
    auto totalDuration = std::chrono::duration_cast<std::chrono::milliseconds>(endTime - startTime);
    
    // Lock the mutex to safely output to std::cout
    std::lock_guard<std::mutex> lock(coutMutex);
    std::cout << "Test completed successfully!\n";
    std::cout << "Total time for the entire test: " << totalDuration.count() << " ms\n";

    return 0;
}
