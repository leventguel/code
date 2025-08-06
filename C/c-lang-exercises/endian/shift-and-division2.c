#include <stdio.h>

int a = -1;
int c, d;

int main(void)
{
  c = a >> 1;
  d = a / 2;
  printf("%d %d %d\n", a, c, d);
  return 0;
}
