#include <stdio.h>
long mul(long a, long b) {
    int res[2] = {0};
    asm ("mul %[b];"
         : "=a" (res[0]), "=d" (res[1])
         : "0" (a), [b] "r" (b));
    return *(long*)(res);
}

int main(void) {
    printf("6*4 == %ld\n", mul(6, 4)); // prints 6*4 == 24
}
