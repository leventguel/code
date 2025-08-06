#include <stdio.h>
#include <stdlib.h>

const char *p;

void this_is_OK(void) {
  const char c_str[] = "Everything OK";
  const char *p = c_str;
}
/* p is inaccessible outside the scope of string c_str */

void innocuous(void) {
  if(p)
  printf("%s\n", &*p);
}

int main(void) {
  this_is_OK();
  innocuous();
  return EXIT_SUCCESS;
}

/*
 * In this compliant solution, p is declared with the same storage duration as c_str, preventing p
 * from taking on an indeterminate value outside of this_is_OK().
 */
