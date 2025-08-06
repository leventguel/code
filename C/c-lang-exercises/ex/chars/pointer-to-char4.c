#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../free/safe_free.h"

int
main ()
{

/* not possible
char *prefix = '+';
*/
  char *prefix;
  prefix = (char *) malloc (2);
  *prefix = '+';
  *(prefix + 1) = 0;

  printf ("%c\n", *prefix);
  safeFree (prefix);
  return EXIT_SUCCESS;
}
