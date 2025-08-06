#define __STDC_WANT_LIB_EXT1__ 1

#include <stdio.h>
#include <stdlib.h>

#include <safeclib/safe_config.h>
#include <safeclib/safe_lib.h>
#include <safeclib/safe_compile.h>
#include <safeclib/safe_mem_lib.h>
#include <safeclib/safe_str_lib.h>

void get_y_or_n(void)
{
  char *response = NULL;
  size_t len;
  
  puts("Continue? [y] n: ");
  if((getline(&response, &len, stdin) < 0) || (len && response[0] == '\n'))
    {
      free(response);
      exit(0);
    }
  free(response);
}

int main(void)
{
  constraint_handler_t oconstraint =
    set_mem_constraint_handler_s(ignore_handler_s);
  
  get_y_or_n();
  
  return EXIT_SUCCESS;
}
