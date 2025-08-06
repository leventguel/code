/*
 * This compliant solution stores the structure returned by the call to addressee() as my_x before
 * calling the printf() function. When the array is modified, its lifetime is no longer temporary
 * but matches the lifetime of the block in main().
 *
 */

#include <stdio.h>

struct X { int a[6]; };
struct X addressee(void)
{
  struct X result = { { 1, 2, 3, 4, 5, 6 } };
  return result;
}

int main(void)
{
  struct X my_x = addressee();
  
  printf("%x\n", (unsigned) ++(my_x.a[0]));
  return 0;
}
