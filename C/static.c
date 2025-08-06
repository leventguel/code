#include <stdio.h>

int *
foo (int n)
{
  static int p = 0;
  if (n > 0)
    {
      printf ("n = %d, p = %d\n", n, p);
      foo (n - 1);
    }
  return &p;
}

int
main (void)
{
  *foo (0) = 42;
  foo (5);
  return 0;
}
