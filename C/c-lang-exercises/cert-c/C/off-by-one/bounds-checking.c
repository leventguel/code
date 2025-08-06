#define __STDC_WANT_LIB_EXT1__ 1

#include <stdio.h>
#include <stdlib.h>
#include <safeclib/safe_lib.h>
#include <safeclib/safe_str_lib.h>

void get_y_or_n(void)
{
  char response[8];
  size_t len = sizeof(response);
  
  puts("Continue? [y] n: ");
  gets_s(response, len);
  
  if (response[0] == 'n')
    exit(0);
}

int main(void)
{
  get_y_or_n();
  return EXIT_SUCCESS;
}
