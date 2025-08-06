#include <stdio.h>

int
main (void)
{
  int x;
  x = 20;
  printf ("%d\n", x);
  printf ("%d %d\n", x, x = 4);
  printf ("%d\n", x);
  return 0;
}
