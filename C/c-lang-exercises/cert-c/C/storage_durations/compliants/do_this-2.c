#include <stdio.h>
#include <stdlib.h>

const char *p;

void is_this_OK(void) {
  const char c_str[] = "Everything OK?";
  p = c_str;
  p = NULL;
}

void innocuous(void) {
  if(p)
  printf("%s\n", &*p);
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
