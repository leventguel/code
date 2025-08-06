#include <iostream>
#include <vector>
#include <mutex>
#include <thread>
#include <chrono>
#include <atomic>
#include <sstream>

// Entity struct
struct Entity {
    int id;
    float x, y, z;
};

// EntityPool mit globaler Zählung
class EntityPool {
public:
    void add_entity(int id, float x, float y, float z) {
        std::scoped_lock lock(mutex_);
        entities_.emplace_back(Entity{id, x, y, z});
        ++global_allocs;
    }

    void remove_entity() {
        std::scoped_lock lock(mutex_);
        if (!entities_.empty()) {
            Entity e = entities_.back();
            std::cout << "Entity " << e.id << " deallocated safely.\n";
            entities_.pop_back();
            ++global_deallocs;
        }
    }

    ~EntityPool() {
        std::cout << "EntityPool destructor called, cleaning up resources.\n";
    }

    static std::atomic<int> global_allocs;
    static std::atomic<int> global_deallocs;

private:
    std::vector<Entity> entities_;
    std::mutex mutex_;
};

std::atomic<int> EntityPool::global_allocs{0};
std::atomic<int> EntityPool::global_deallocs{0};

// Thread-lokale Statistik
struct LocalStats {
    int allocations = 0;
    int deallocations = 0;
    std::chrono::nanoseconds total_time = std::chrono::nanoseconds::zero();
};

thread_local LocalStats local_stats;

void thread_function(EntityPool& pool, int thread_id) {
    auto start = std::chrono::high_resolution_clock::now();

    for (int i = 0; i < 100; ++i) {
        pool.add_entity(i + thread_id * 100, 1.0f * i, 2.0f * i, 3.0f * i);
        ++local_stats.allocations;
        std::this_thread::sleep_for(std::chrono::microseconds(50)); // simulate work
    }

    for (int i = 0; i < 100; ++i) {
        pool.remove_entity();
        ++local_stats.deallocations;
        std::this_thread::sleep_for(std::chrono::microseconds(50)); // simulate work
    }

    auto end = std::chrono::high_resolution_clock::now();
    local_stats.total_time = std::chrono::duration_cast<std::chrono::nanoseconds>(end - start);

    // Thread-Abschlussbericht
    std::ostringstream oss;
    oss << "Thread " << thread_id << " finished. "
        << "Allocs: " << local_stats.allocations
        << ", Deallocs: " << local_stats.deallocations
        << ", Time: " << local_stats.total_time.count() / 1'000'000 << " ms\n";
    std::cout << oss.str();
}

int main() {
    EntityPool pool;

    const int num_threads = 4;
    std::vector<std::thread> threads;

    for (int i = 0; i < num_threads; ++i)
        threads.emplace_back(thread_function, std::ref(pool), i);

    for (auto& t : threads)
        t.join();

    std::cout << "\n--- Globale Statistik ---\n";
    std::cout << "Gesamt: "
              << EntityPool::global_allocs.load() << " Allocierungen, "
              << EntityPool::global_deallocs.load() << " Freigaben\n";

    return 0;
}
