/*
 * EXP36-C-EX1: Some hardware architectures have relaxed requirements with regard to pointer
 * alignment. Using a pointer that is not properly aligned is correctly handled by the architecture, 
 * although there might be a performance penalty. On such an architecture, improper pointer alignment
 * is permitted but remains an efficiency problem.
 *
 * EXP36-C-EX2: If a pointer is known to be correctly aligned to the target type, then a cast to that
 * type is permitted. There are several cases where a pointer is known to be correctly aligned to the
 * target type. The pointer could point to an object declared with a suitable alignment specifier. It
 * could point to an object returned by aligned_alloc(), calloc(), malloc(), or realloc(),
 * as per the C standard, section 7.22.3, paragraph 1 [ISO/IEC 9899:2011].
  
 * This compliant solution uses the alignment specifier, which is new to C11, to declare the char
 * object c with the same alignment as that of an object of type int. As a result, the two pointers
 * reference equally aligned pointer types
 *
 */

#include <stdalign.h>
#include <assert.h>

#define DEBUG

void func(void)
{
  /* Align c to the alignment of an int */
  alignas(int) char c = 'x';
  int *ip = (int *)&c;
  char *cp = (char *)ip;
 
  /* Both cp and &c point to equally aligned objects */
  assert(cp == &c);
}

int main(void)
{
  func();
  return 0;
}
