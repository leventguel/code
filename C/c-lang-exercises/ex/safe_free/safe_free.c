#include <stddef.h>
#include <stdlib.h>
#include "safe_free.h"

void
saferFree (void **pp)
{
  if (pp != NULL && *pp != NULL)
    {
      free (*pp);
      *pp = NULL;
    }
}
