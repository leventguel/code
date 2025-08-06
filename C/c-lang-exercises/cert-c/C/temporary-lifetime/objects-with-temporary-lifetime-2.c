/*
 * This noncompliant code example attempts to retrieve an array and increment the array’s first
 * value. The array is part of a struct that is returned by a function call. Consequently, the array
 * has temporary lifetime, and modifying the array is undefined behavior.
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
  printf("%x\n", ++(addressee().a[0]));
  return 0;
}
