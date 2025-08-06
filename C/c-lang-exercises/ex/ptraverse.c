#include <stdio.h>

int ar[20], *ip;

int
main ()
{

  printf ("Array:");
  for (ip = &ar[0]; ip < &ar[20]; ip++)
    {
      *ip = 0;
      printf ("%d", *ip);
    }
  printf ("\n");

  printf ("Array:");
  for (int i = 0; i < 20; i++)
    {
      printf ("%2d", ar[i]);
    }
  printf ("\n");

  return 0;
}
