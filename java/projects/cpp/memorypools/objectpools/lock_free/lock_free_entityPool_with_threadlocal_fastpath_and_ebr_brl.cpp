#include <iostream>
#include <thread>
#include <vector>
#include <mutex>
#include <atomic>
#include <cstdlib> // Für std::rand

// Mutex für Thread-sichere Ausgabe
std::mutex cout_mutex;

void deallocateEntity(int id) {
    // Hier wird die Ausgabe mit dem Mutex gesichert
    {
        std::lock_guard<std::mutex> lock(cout_mutex);
        std::cout << "Entity " << id << " deallocated safely.\n";
    }
}

void testEntities(int numEntities) {
    std::vector<std::thread> threads;

    // Erzeuge und starte Threads, die die Entitäten deallokieren
    for (int i = 0; i < numEntities; ++i) {
        threads.push_back(std::thread(deallocateEntity, i));
    }

    // Warte darauf, dass alle Threads beendet sind
    for (auto& t : threads) {
        t.join();
    }
}

int main() {
    const int numEntities = 32; // Anzahl der zu deallokierenden Entitäten

    std::cout << "Starting test...\n";

    // Testausführung
    auto start_time = std::chrono::high_resolution_clock::now();
    testEntities(numEntities);
    auto end_time = std::chrono::high_resolution_clock::now();

    // Berechne und gebe die Gesamtlaufzeit aus
    auto duration = std::chrono::duration_cast<std::chrono::milliseconds>(end_time - start_time);
    std::cout << "Test completed successfully!\n";
    std::cout << "Total time for the entire test: " << duration.count() << " ms\n";

    return 0;
}
