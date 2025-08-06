#include <stdio.h>
#include <stdlib.h>

int
main ()
{

  int a[][4] = {
    {5, 7, 5, 9},
    {3, 4, 3, 2},
    {2, 1, 3, 5},
  };

  int *p;
  int (*q)[4];

  p = (int *) a;
  p = (int (*)) a;
  p = a[0];
  p = &a[0][0];
  q = a;

  printf ("\n%p %p", p, q);
  p++;
  q++;
  printf ("\n%p %p\n", p, q);

  return EXIT_SUCCESS;
}
