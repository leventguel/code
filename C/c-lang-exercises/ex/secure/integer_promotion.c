#include <stdio.h>
#include <stdlib.h>
#include <limits.h>

int
main (void)
{
  signed char cresult, c1, c2, c3;
  c1 = 100;
  c2 = 3;
  c3 = 4;
  cresult = c1 * c2 / c3;
  printf ("%d\n", cresult);

  return EXIT_SUCCESS;
}
