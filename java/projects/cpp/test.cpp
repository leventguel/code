#include <iostream>
#include <atomic>

int main() {
    std::atomic<size_t> allocatedBlocks(0);  // Should work if everything is correct

    allocatedBlocks.fetch_add(1, std::memory_order_relaxed);

    std::cout << "Allocated blocks: " << allocatedBlocks.load() << std::endl;

    return 0;
}
