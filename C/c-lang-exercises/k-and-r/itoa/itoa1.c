#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <limits.h>

void reverse(char s[])
{
  int c, i, j;

  /* don't handle the terminating '\0' */
  for (i=0, j = strlen(s)-1; i<j; i++, j--)
    {
      c = s[i];
      s[i] = s[j];
      s[j] = c;
    }
}

void itoa(int n, char s[])
{
  int i;
  int sign;
  
  if ((sign = n) < 0) /* record sign */
    n = -n;
  
  i=0;

  do
    {
      /* generate digits in reverse order */
      s[i++] = n % 10 + '0'; /* get next digit */
    } while ((n /= 10) > 0); /* delete it */

  if(sign < 0)
    s[i++] = '-';
  s[i] = '\0'; /* null terminate */
  reverse(s);
}

int main(void)
{
  long N;
  char buf[11];
  printf("INT_MAX = %d\n", INT_MAX);


  N = 6565656565;
  memset(buf, 0, 11);
  
  if(N > INT_MAX || N < INT_MIN)
    {
      fprintf(stderr, "overflow/underflow\n");
      exit(EXIT_FAILURE);
    }
  else
    {
      itoa(N, buf);
      printf("%s\n", buf);
    }
}
