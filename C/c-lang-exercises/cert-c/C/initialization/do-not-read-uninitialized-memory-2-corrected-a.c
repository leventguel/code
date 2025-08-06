#include <stdio.h>

/* Get username and password from user, return -1 on error */

extern int do_auth(void);

enum { BUFFERSIZE = 24 };

void report_error(const char *msg) {
  char buffer[BUFFERSIZE]; /* better yet to not use a local and pass the msg directly onto the function */
  if(0 < snprintf(buffer, BUFFERSIZE, "Error: %s", msg)) /* use safe version of sprintf and check for return value */
    printf("%s\n", buffer);
  else
    puts("Unknown error"); /* Account for the error message being something else */
}

int main(void) {
  if (do_auth() == -1) {
    report_error("Unable to login");
  }
  return 0;
}
