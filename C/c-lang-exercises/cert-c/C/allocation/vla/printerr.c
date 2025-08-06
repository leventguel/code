#include <stdio.h>
#include <errno.h>
#include <alloca.h>
#include <safeclib/safe_types.h>
#include <safeclib/safe_str_lib.h>

void printerr(errno_t errnum)
{
  rsize_t size = strerrorlen_s(errnum)+1;
  char msg[size]; /* VLA */
  if(strerror_s(msg, size, errnum) != 0)
    {
      fputs(msg, stderr);
    }
  else
    {
      fputs("unknown error", stderr);
    }
}

int main(void)
{
}
