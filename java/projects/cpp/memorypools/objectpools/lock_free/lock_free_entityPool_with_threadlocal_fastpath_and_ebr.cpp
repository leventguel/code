#include <atomic>
#include <vector>
#include <thread>
#include <iostream>
#include <chrono>
#include <mutex>
#include <unordered_set>

constexpr int NUM_THREADS = 8;
constexpr int NUM_ENTITIES = 100;

std::atomic<size_t> global_epoch{0};
thread_local size_t local_epoch[NUM_THREADS] = {};

std::mutex cout_mutex;

struct Entity {
    int id;
    explicit Entity(int i) : id(i) {}
};

class EntityPool {
public:
    std::vector<Entity*> pool;
    std::atomic<size_t> index{0};

    EntityPool() {
        for (int i = 0; i < NUM_ENTITIES; ++i)
            pool.push_back(new Entity(i));
    }

    ~EntityPool() {
        for (auto* e : pool)
            delete e;
    }

    Entity* allocate() {
        size_t i = index.fetch_add(1);
        return (i < pool.size()) ? pool[i] : nullptr;
    }

    void deallocate(Entity* entity, int thread_id) {
        local_epoch[thread_id] = global_epoch.load(std::memory_order_acquire);

        // Warten auf sicheren Zeitpunkt zur Freigabe
        while (global_epoch.load(std::memory_order_acquire) <= local_epoch[thread_id]) {
            std::this_thread::sleep_for(std::chrono::milliseconds(1));
        }

        {
            std::lock_guard<std::mutex> lock(cout_mutex);
            std::cout << "Entity " << entity->id << " deallocated safely.\n";
        }
    }
};

void epoch_updater(std::atomic<bool>& running) {
    while (running.load()) {
        std::this_thread::sleep_for(std::chrono::milliseconds(10));
        global_epoch.fetch_add(1, std::memory_order_relaxed);
    }
}

int main() {
    std::cout.setf(std::ios::unitbuf); // Flush automatisch

    EntityPool pool;
    std::atomic<bool> running{true};
    std::thread epoch_thread(epoch_updater, std::ref(running));

    std::vector<std::thread> threads;
    auto start = std::chrono::high_resolution_clock::now();

    for (int i = 0; i < NUM_THREADS; ++i) {
        threads.emplace_back([&, i]() {
            Entity* e = pool.allocate();
            if (e) {
                std::this_thread::sleep_for(std::chrono::milliseconds(10));
                pool.deallocate(e, i);
            }
        });
    }

    for (auto& t : threads)
        t.join();

    running = false;
    epoch_thread.join();

    auto end = std::chrono::high_resolution_clock::now();
    auto duration = std::chrono::duration_cast<std::chrono::milliseconds>(end - start);

    std::cout << "Test completed successfully!\n";
    std::cout << "Total time for the entire test: " << duration.count() << " ms\n";
    return 0;
}
