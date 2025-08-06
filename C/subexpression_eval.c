/* compile as gcc -o add2 subexpresssion_aval.c */
#include <stdio.h>

int
main (void)
{
  int x, y;
  y = 20;
  printf ("%d\n", x);
  printf ("%d, %d\n", x, x = 4);
  printf ("%d, %d\n", x, y);
  return 0;
}
