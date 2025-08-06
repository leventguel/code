#include "LockFreeEntityPool.hpp"
#include <chrono>
#include <vector>
#include <thread>
#include <iostream>
#include <numeric>

class GameEntity {
public:
    int hp, dmg;
    GameEntity(int h, int d) : hp(h), dmg(d) {}

    static void* operator new(std::size_t);
    static void operator delete(void*);
};

static LockFreePool<GameEntity, 64, false> entityPool;

void* GameEntity::operator new(std::size_t) {
    return entityPool.allocate();
}

void GameEntity::operator delete(void* ptr) {
    entityPool.deallocate(ptr);
}

int main() {
    constexpr int numThreads = 8;
    constexpr int perThreadAlloc = 200'000;

    std::vector<std::thread> threads;
    std::vector<long long> durations(numThreads, 0);

    auto t0 = std::chrono::high_resolution_clock::now();

    for (int t = 0; t < numThreads; ++t) {
        threads.emplace_back([&, t] {
            auto start = std::chrono::high_resolution_clock::now();
            std::vector<GameEntity*> localEntities;
            localEntities.reserve(perThreadAlloc);

            for (int i = 0; i < perThreadAlloc; ++i) {
                localEntities.push_back(new GameEntity(100, 25));
            }

            for (auto* e : localEntities)
                delete e;

            auto end = std::chrono::high_resolution_clock::now();
            durations[t] = std::chrono::duration_cast<std::chrono::milliseconds>(end - start).count();
        });
    }

    for (auto& th : threads) th.join();

    auto t1 = std::chrono::high_resolution_clock::now();
    auto total_ms = std::chrono::duration_cast<std::chrono::milliseconds>(t1 - t0).count();

    // Statistik ausgeben
    std::cout << "\n--- Benchmark-Statistik ---\n";
    std::cout << "Threads: " << numThreads << "\n";
    std::cout << "Allokationen pro Thread: " << perThreadAlloc << "\n";
    std::cout << "Total Entities: " << (numThreads * perThreadAlloc) << "\n";
    std::cout << "Real (neue) Allokationen: " << entityPool.getTotalAllocated() << "\n";
    std::cout << "Gesamtlaufzeit: " << total_ms << " ms\n";

    for (int i = 0; i < numThreads; ++i)
        std::cout << "Thread " << i << ": " << durations[i] << " ms\n";

    std::cout << "Durchschnitt pro Thread: "
              << std::accumulate(durations.begin(), durations.end(), 0LL) / numThreads
              << " ms\n";

    entityPool.cleanup();
}
