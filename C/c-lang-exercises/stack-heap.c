/* when you do 'char **foos = NULL' then foos is allocated on the stack
 * or for that matter if you just do 'char **foos;' without an initialization then foos is also on the stack
 * if you do 'foos = malloc(whatever)' then foos is still allocated on the stack, but it points to somewhere in the heap
 */

#include <assert.h>
#include <stdio.h>
#include <stdlib.h>

enum { MAX_FOOS = 100 };

int
main(void)
{
  char *(*foos);
  foos = malloc(sizeof *foos * MAX_FOOS);
  assert(foos);
  
  foos[0] = "Hello world";
  foos[1] = "All the world's a stage";
  printf("%s: %s\n", foos[0], foos[1]);
}
