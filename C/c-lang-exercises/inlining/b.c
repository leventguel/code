#include <stdio.h>

inline int foo(void) { return 2; }

int main(void) {
  printf("%d\n", foo());
}
