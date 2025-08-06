#include <assert.h>

#define assert(c) if (!(c))  __builtin_trap()

int main(void)
{
    for (int i = 0; i < 10; i++) {
        assert(i < 5);
    }
}
