/*
 * In this noncompliant example, the char pointer &c is converted to the more strictly aligned int
 * pointer ip. On some implementations, cp will not match &c. As a result, if a pointer to one object
 * type is converted to a pointer to a different object type, the second object type must not require
 * stricter alignment than the first.
 *
 */

#include <assert.h>

void func(void) {
  char c = 'x';
  int *ip = (int *)&c; /* This can lose information */
  char *cp = (char *)ip;
  
  /* Will fail on some conforming implementations */
  assert(cp == &c);
}

int main(void)
{
  func();
  return 0;
}

/*
 * Do not convert a pointer value to a pointer type that is more strictly aligned than the referenced
 * type. Different alignments are possible for different types of objects. If the type-checking system
 * is overridden by an explicit cast or the pointer is converted to a void pointer (void *) and then to
 * a different type, the alignment of an object may be changed.
 * The C Standard, 6.3.2.3, paragraph 7 [ISO/IEC 9899:2011], states
 * A pointer to an object or incomplete type may be converted to a pointer to a different object
 * or incomplete type. If the resulting pointer is not correctly aligned for the referenced
 * type, the behavior is undefined.
 * If the misaligned pointer is dereferenced, the program may terminate abnormally. On some architectures, 
 * the cast alone may cause a loss of information even if the value is not dereferenced if the
 * types involved have differing alignment requirements.
 *
 */
