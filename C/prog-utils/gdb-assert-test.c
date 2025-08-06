#include <assert.h>

#ifdef DEBUG
#  if __GNUC__
#    define assert(c) if (!(c))  __builtin_trap()
#  elif _MSC_VER
#    define assert(c) if (!(c)) __debugbreak()
#  else
#    define assert(c) if (!(c)) *(volatile int *)0 = 0
#  endif
#else
#  define assert(c)
#endif

int main(void)
{
    for (int i = 0; i < 10; i++) {
        assert(i < 5);
    }
}
