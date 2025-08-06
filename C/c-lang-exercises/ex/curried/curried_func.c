#include <stdio.h>
#include <stdlib.h>

/* A function that accepts an int, and returns a function
   pointer that accepts a second int and returns an int. */
typedef int (function_t) (int);
function_t *curried_C (int);

int
main ()
{

/* supply both arguments */
  curried_C (3) (4);

/* supply one argument at a time */
  function_t *f = curried_C (3);
  f (4);
}
