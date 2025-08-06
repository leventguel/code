/*
 * This compliant solution avoids the use of the foo_header pointer.
 *
 */

#include <string.h>

struct foo_header {
  int len;
  /* ... */
};

void func(char *data, size_t offset) {
  struct foo_header header;
  
  memcpy(&header, data + offset, sizeof(header));
  /* ... */
}
