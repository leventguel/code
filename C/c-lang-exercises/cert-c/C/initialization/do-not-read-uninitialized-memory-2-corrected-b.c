#include <stdio.h>

/* Get username and password from user, return -1 on error */

extern int do_auth(void);

enum { BUFFERSIZE = 24 };

void report_error(const char *msg) {
  printf("Error: %s\n", msg); /* even less error prone is to print the message directly instead of using an intermediary buffer */
}

int main(void) {
  if (do_auth() == -1) {
    report_error("Unable to login");
  }
  return 0;
}
