#include <time.h>
#include <unistd.h>
#include <stdlib.h>
#include <sys/time.h>

void func(void) {
  struct timeval tv;
  unsigned long junk;
  
  gettimeofday(&tv, NULL);
  srandom((getpid() << 16) ^ tv.tv_sec ^ tv.tv_usec ^ junk);
}

/* This behavior is characteristic of some distributions derived from Debian Linux that use 
 * unin-itialized memory as a source of entropy because the value stored in junk is indeterminate. 
 * How-ever, because accessing an indeterminate value is undefined behavior, compilers may optimize
 * out the uninitialized variable access completely, leaving only the time and process ID and 
 * result-ing in a loss of desired entropy.
 * In security protocols that rely on unpredictability, such as RSA encryption, a loss in entropy 
 * re-sults in a less secure system.
 */
