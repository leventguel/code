#include <stdio.h>
void get_cpuid(void) {
    int res[4] = {0};
    asm ("movq $0, %%rax;"
         "cpuid;"
         : "=b" (res[0]), "=d" (res[1]), "=c" (res[2])
         :: "eax");
    printf("Vendor string: %s\n", (char*)(&res)); // outputs GenuineIntel on my CPU
}

int main(void) {
    get_cpuid();
}
