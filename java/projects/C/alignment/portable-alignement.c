#include <stdlib.h>
#include <stdio.h>
#define _POSIX_C_SOURCE 200112L

void *aligned_alloc(size_t alignment, size_t size) {
    void *ptr;
    if (posix_memalign(&ptr, alignment, size) != 0) {
        return NULL;
    }
    return ptr;
}

int main() {
    size_t alignment = 64; // Ensure 64-byte alignment for performance
    size_t size = 1024;    // Allocate 1024 bytes

    void *aligned_memory = aligned_alloc(alignment, size);
    if (aligned_memory) {
        printf("Allocated aligned memory at address: %p\n", aligned_memory);
        free(aligned_memory);
    } else {
        printf("Failed to allocate aligned memory.\n");
    }

    return 0;
}