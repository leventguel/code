#include <stdio.h>
#include <stdlib.h>

const char *p;

void this_is_OK(void) {
  static const char c_str[] = "Everything OK";
  /* to make the storage duration the same we also made p a constant, but here we are shadowing a global variable */
  static const char *p = c_str; /* even making it all static cannot make the shadowing undone */
 
}
/* p is still inaccessible outside the scope of string c_str, since p here is uninitilized and a different entity */

/* only solution will be to return a value from this_is_OK and assign it to p in main, but that's prohibited by the function signature, 
 * until we change it. However changing signatures to make code work is not idiomatic, so we don't do it.
 * look in full-example-2-corrected.c
 */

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
