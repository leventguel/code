#include <stdio.h>
#include <stdlib.h>

const char *p; /* p has static storage duration, it's uninitialized so it's in .bss */

void is_this_OK(void) {
  const char c_str[] = "Everything OK?"; /* c_string has automatic storage duration, so it's on the stack ? */
  /* well, it's a constant and lands in .rodata, but at runtime it's value will be on the stack ? */ 
  p = c_str; /* automatic storage is assigned to static storage, what does it mean ? */
  /* we assigned c_str to the pointer in the global namespace but c_str will cease to exist after scope
   * automatic storage is on the stack, uninitialized static storage is in .bss.
   * when is_this_OK is in runtime scope (gets executed) it's activation record is on the stack along with copies of the variables
   * when c_str ceases to exist p will point to garbage.
   */
}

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
