#include <stdio.h>

const char *p; /* static storage duration */

void dont_do_this(void) {
  const char c_str[] = "This will change"; /* automatic storage duration */
  /* The assignment itself is
   * valid, but it is invalid for c_str to go out of scope while p holds its address, as happens at the
   * end of dont_do_this().
   */
  p = c_str; /* Dangerous */
}

void innocuous(void) {
  printf("%s\n", p);
}

int main(void) {
  dont_do_this();
  innocuous();
  return 0;
}
