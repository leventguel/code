#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../free/safe_free.h"

int
main ()
{

  char *prefix = (char *) malloc (2);
  *prefix = '+';
  *(prefix + 1) = 0;

/* not possible
char *prefix = '+';
*/
  printf ("%c\n", *prefix);
  safeFree (prefix);
  return EXIT_SUCCESS;
}
