/*
 * Some architectures require that pointers are correctly aligned when accessing objects larger than a
 * byte. However, it is common in system code that unaligned data must be copied to a properly aligned 
 * memory location, such as in this noncompliant code example (for example, the network stacks).
 *
 * Assigning an unaligned value to a pointer that references a type that needs to be aligned is 
 * undefined behavior. An implementation may notice, for example, that tmp and header must be
 * aligned and use an inline memcpy() that uses instructions that assume aligned data.
 *
 */

#include <string.h>

struct foo_header {
  int len;
  /* ... */
};

void func(char *data, size_t offset) {
  struct foo_header *tmp;
  struct foo_header header;
  
  tmp = (struct foo_header *)(data + offset);
  memcpy(&header, tmp, sizeof(header));
  
  /* ... */
}
