#include <stdio.h>

long long
fib (long long n)
{
  long long last = 1;			/* Initial value is fib (1). */
  long long prev = 0;			/* Initial value controls fib (2). */
  long long i;
  for (i = 1; i < n; ++i)
    /* If n is 1 or less, the loop runs zero times, */
    /* since i < n is false the ﬁrst time. */
    {
      /* Now last is fib (i) */
      /* and prev is fib (i − 1). */
      /* Compute fib (i + 1). */
      long long next = (long long)prev + (long long)last;
      /* Shift the values down. */
      prev = last;
      last = next;
      /* Now last is fib (i + 1) */
      /* and prev is fib (i). */
      /* But that won’t stay true for long, */
      /* because we are about to increment i. */
    }
  return last;
}

int
main ()
{
  printf ("%lld\n", fib(100));
}