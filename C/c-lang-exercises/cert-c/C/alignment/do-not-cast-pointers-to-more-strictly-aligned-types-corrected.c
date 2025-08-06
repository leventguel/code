/*
 * In this compliant solution, the char value is stored into an object of type int so that the pointer's
 * value will be properly aligned.
 *
 */

#include <assert.h>

void func(void) {
  char c = 'x';
  int i = c;
  int *ip = &i;
   
  assert(ip == &i);
}

int main(void)
{
  func();
  return 0;
}
