#include <stdio.h>
#include <stdint.h>
#include <limits.h>
#include "coroutine.h"

int
ascending (ccrContParam)
{
  ccrBeginContext;
  size_t i;
  ccrEndContext (foo);

  ccrBegin (foo);
  for (foo->i = 0; foo->i < 10; foo->i++)
    {
      ccrReturn (foo->i);
    }
  ccrFinish (-1);
}

void
main (void)
{
  ccrContext z = 0;
  do
    {
      printf ("got number %d\n", ascending (&z));
    }
  while (z);
}
