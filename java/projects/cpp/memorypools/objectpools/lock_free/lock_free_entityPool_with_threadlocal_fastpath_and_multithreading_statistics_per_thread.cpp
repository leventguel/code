#include <iostream>
#include <thread>
#include <vector>
#include <memory>
#include <barrier>
#include <chrono>
#include <mutex>

struct Entity {
    int id;
    float x, y, z;
};

class EntityPool {
public:
    void add_entity(int id, float x, float y, float z) {
        std::scoped_lock lock(mutex_);
        entities_.emplace_back(Entity{id, x, y, z});
    }

    void remove_entity() {
        std::scoped_lock lock(mutex_);
        if (!entities_.empty()) {
            Entity e = entities_.back();
            std::cout << "Entity " << e.id << " deallocated safely.\n";
            entities_.pop_back();
        }
    }

    ~EntityPool() {
        std::cout << "EntityPool destructor called, cleaning up resources.\n";
    }

private:
    std::vector<Entity> entities_;
    std::mutex mutex_; // thread-safe for this example
};

struct LocalStats {
    int allocs = 0;
    int deallocs = 0;
    std::chrono::time_point<std::chrono::high_resolution_clock> start, end;
};

void thread_function(int thread_id, std::barrier<>& sync_barrier, EntityPool& pool, LocalStats& stats) {
    stats.start = std::chrono::high_resolution_clock::now();

    for (int i = 0; i < 32; ++i) {
        pool.add_entity(i + thread_id * 100, i * 1.0f, i * 2.0f, i * 3.0f);
        stats.allocs++;
    }

    for (int i = 0; i < 32; ++i) {
        pool.remove_entity();
        stats.deallocs++;
    }

    stats.end = std::chrono::high_resolution_clock::now();
    sync_barrier.arrive_and_wait();
    std::cout << "Thread " << thread_id << " finished...\n";
}

int main() {
    constexpr int num_threads = 4;
    std::vector<std::thread> threads;
    std::vector<std::unique_ptr<EntityPool>> pools(num_threads);
    std::vector<LocalStats> stats(num_threads);
    std::barrier sync_barrier(num_threads + 1);

    for (int i = 0; i < num_threads; ++i) {
        pools[i] = std::make_unique<EntityPool>();
        threads.emplace_back(thread_function, i, std::ref(sync_barrier), std::ref(*pools[i]), std::ref(stats[i]));
    }

    sync_barrier.arrive_and_wait(); // Hauptthread wartet auf alle Worker

    for (auto& t : threads) {
        t.join();
    }

    std::cout << "\n--- Statistiken ---\n";
    for (int i = 0; i < num_threads; ++i) {
        auto duration = std::chrono::duration_cast<std::chrono::microseconds>(stats[i].end - stats[i].start);
        std::cout << "Thread " << i << ": "
                  << stats[i].allocs << " Allocierungen, "
                  << stats[i].deallocs << " Freigaben, "
                  << "Dauer: " << duration.count() << " µs\n";
    }

    return 0;
}
