#include <stdio.h>

void a(void);
void b(void);

void a(void)
{
  int   *x = (int *) 0x012345FF;
  double y = -63454;
  (void) x;
  (void) y;
}

void b(void)
{
  int   *x;
  double y;
  printf ("%p, %f\n", (void*)x, y);
}

int main(void)
{
  a ();
  b ();
  return 0;
}

/* when a()'s stack frame goes out of scope it's pushed back to the call stack, the stack frame of b() will match over a()'s
 * old stack frame in the call stack (the old stack frame got invalidated and moved out of the call stack but the call stack itself is 
 * the place where the storage is and it is only cleared off when the call stack frame of main is pushed out and invalidated) 
 * and so x and y will take the values found there (since x and y weren't initialized).
 * if you don't want that to happen to automatic variables then don't forget to initialize them properly.
 * uninitialized automatic variables are placed in .bss
 * global variables and static function variables are placed in .data section and initialized to 0.
 * weather the stack frame stems from .bss or .data section is irrelevant (that's the domain of the machine/OS)
 */
