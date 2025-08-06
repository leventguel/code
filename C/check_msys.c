#include <stdio.h>

int main() {
#ifdef __MINGW32__
    printf("Running on an MSYS system.\n");
#else
    printf("Not running on an MSYS system.\n");
#endif
    return 0;
}
