#include <stdio.h>
#include <stdlib.h>

const char *p; /* p has static storage duration (until end of main), it's uninitialized so it's in .bss */

void is_this_OK(void) {
  /* the obvious solution is to make c_str static, 
   * since static variables have duration until end of main
   */
  static const char c_str[] = "Everything OK?";
  p = c_str;
}

/* moral of the story is to match storage durations of inter-assignable stuff.
 * by its type signature alone p in the global namespace looks like non-matching with c_strs
 * but remember making p static in the global namespace has a different purpose (hiding it from other TUs)
 * and is also not needed since p is already static.
 * a second moral of the story is to know your storage durations, don't rely on type signatures alone!
 * full-example-1-still-incorrect.c is valid but does not capture the original intent.
 * so not all correct solutions are adequate.
 * However given the type signature of is_this_OK one would assume that if it's purely about side-effects, then
 * for that purpose full-example-1-still-incorrect.c might be adequate (closed in itself).
 */

void innocuous(void) {
  if(p)
  printf("%s\n", p);
}

int main(void) {
  is_this_OK();
  innocuous();
  return(EXIT_SUCCESS);
}

/*
 * If it is necessary for p to be defined with static storage duration but c_str with a more limited
 * duration, then p can be set to NULL before c_str is destroyed. This practice prevents p from taking
 * on an indeterminate value, although any references to p must check for NULL.
 *
 */
