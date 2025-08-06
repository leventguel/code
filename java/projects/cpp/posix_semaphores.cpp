#include <iostream>
#include <thread>
#include <semaphore.h>

sem_t sem;

void limitedAccess(int id) {
    sem_wait(&sem); // Decrease semaphore count
    std::cout << "Thread " << id << " is executing\n";
    std::this_thread::sleep_for(std::chrono::seconds(1)); // Simulate work
    sem_post(&sem); // Increase semaphore count
}

int main() {
    sem_init(&sem, 0, 3); // Allow 3 threads at a time

    std::thread t1(limitedAccess, 1);
    std::thread t2(limitedAccess, 2);
    std::thread t3(limitedAccess, 3);
    std::thread t4(limitedAccess, 4);

    t1.join();
    t2.join();
    t3.join();
    t4.join();

    sem_destroy(&sem); // Clean up
    return 0;
}