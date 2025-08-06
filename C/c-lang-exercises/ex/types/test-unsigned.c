#include <stdio.h>
#include <limits.h>

int main()
{
  int n = 0;
  unsigned m = 0;

  n = -44;
  m = -44;
  printf("%d %u\n", n, m);
  m = -44;
  printf("%d %d\n", n, -(UINT_MAX - m + 1));
  m = 0;
  printf("%d %d\n", n, m);
  m = -1;
  printf("%d %u\n", n, m);
  printf("%d %u\n", n, -(UINT_MAX - m + 1));
  printf("%d -%u\n", n, UINT_MAX - m + 1);
  return 0;
}
