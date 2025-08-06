#include <stdio.h>
#include <stdlib.h>

typedef int (*funcptr) (int);

int
square (int num)
{
  return num * num;
}

int
main ()
{

  int n = 8;

  funcptr fptr;
  fptr = square;

  printf ("%d squared is %d\n", n, fptr (n));

  return EXIT_SUCCESS;
}
