#include <stdio.h>
#include <stdint.h>
#include <limits.h>
#include "coroutine.h"

int
ascending (void)
{
  static size_t i;

  scrBegin;
  for (i = 0; i < INT_MAX - (INT_MAX - 10); i++)
    {
      scrReturn (i);
    }
  scrFinish (-1);
}


int
main (void)
{
  int i;
  do
    {
      i = ascending ();
      printf ("got number %d\n", i);
    }
  while (i != -1);
}
