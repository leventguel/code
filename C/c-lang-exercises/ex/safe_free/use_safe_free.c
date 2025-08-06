#include <stdio.h>
#include <stdlib.h>
#define retval (EXIT_SUCCESS)
#include <safe_free.h>

int
main ()
{
  int *pi;
  pi = (int *) malloc (sizeof (int));
  *pi = 5;
  printf ("Before: %p\n", (void *) pi);
  safeFree (pi);
  printf ("After: %p\n", (void *) pi);
  safeFree (pi);
  return retval;
}
