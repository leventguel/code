#include <stdio.h>
#include <stdlib.h>
#include <locale.h>

int
main (void)
{
  setlocale (LC_ALL, "");
  printf ("%'3d\n", (int) 0x3f800000);
  printf ("%f\n", (float) 1);
  return EXIT_SUCCESS;
}
