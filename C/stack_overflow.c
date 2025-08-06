#include <stdio.h>

int
fill_stack (int n)
{
  if (n <= 1)			/* This limits the depth of recursion. */
    return 1;
  else
    return fill_stack (n - 1);
}

int
main ()
{
  printf ("%d\n", fill_stack (1000));
}
