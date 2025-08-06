#include <iostream>
#include <vector>
#include <atomic>
#include <algorithm>
#include <memory>
#include <cassert>
#include <chrono>

// Inline für Funktionsaufrufe
inline void print_entity_deallocated(int entity_id) {
    std::cout << "Entity " << entity_id << " deallocated safely.\n";
}

inline void deallocate_entity(std::vector<int>& pool, int entity_id) {
    pool.push_back(entity_id);  // LIFO-Stack-Ansatz für schnelles Zurückgeben
}

// Struktur von Arrays (SoA)
struct EntityPool {
    std::vector<int> ids;
    std::vector<float> x, y, z;

    EntityPool(size_t capacity) {
        ids.reserve(capacity);
        x.reserve(capacity);
        y.reserve(capacity);
        z.reserve(capacity);
    }

    void add_entity(int id, float posX, float posY, float posZ) {
        ids.push_back(id);
        x.push_back(posX);
        y.push_back(posY);
        z.push_back(posZ);
    }

    void remove_entity() {
        if (!ids.empty()) {
            // Entität aus dem Pool entfernen
            int id = ids.back();
            ids.pop_back();
            x.pop_back();
            y.pop_back();
            z.pop_back();
            print_entity_deallocated(id); // Ausgabe zur Deallokierung
        }
    }

    size_t size() const {
        return ids.size();
    }
};

int main() {
    constexpr size_t pool_size = 32;
    EntityPool pool(pool_size);

    // Test: Entitäten hinzufügen
    for (int i = 0; (size_t)i < pool_size; ++i) {
        pool.add_entity(i, float(i * 10), float(i * 20), float(i * 30));
    }

    // Test: Entitäten entfernen
    auto start = std::chrono::high_resolution_clock::now();
    for (size_t i = 0; i < pool_size; ++i) {
        pool.remove_entity();
    }
    auto end = std::chrono::high_resolution_clock::now();

    std::chrono::duration<double> elapsed = end - start;
    std::cout << "Test completed successfully!\n";
    std::cout << "Total time for the entire test: " << elapsed.count() * 1000 << " ms\n";

    return 0;
}
