/*

  EX3_4.C
  =======
  
  Suggested solution to Exercise 3-4
  
*/
    
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <limits.h>

void reverse(char s[]);
void itoa(int n, char s[]);

void reverse(char s[]) {
  int c, i, j;
  for ( i = 0, j = strlen(s)-1; i < j; i++, j--) {
    c = s[i];
    s[i] = s[j];
    s[j] = c;
  }
}

void itoa(int n, char s[]) {
  int i, sign;
  sign = n;
    
  i = 0;
  do {
    s[i++] = abs(n % 10) + '0';
  } while ( n /= 10 );
  if (sign < 0)
    s[i++] = '-';
    
  s[i] = '\0';
  reverse(s);
}

int main(void) {
  char buffer[20];
  long N;
    
  printf("INT_MIN: %d\n", INT_MIN);
  itoa(INT_MIN, buffer);
  printf("Buffer : %s\n", buffer);
  memset(buffer, 0, 20);

  printf("\n");
  
  printf("INT_MAX: %d\n", INT_MAX);
  itoa(INT_MAX, buffer);
  printf("Buffer : %s\n", buffer);
  memset(buffer, 0, 20);

  printf("\n");
  
  N = -6565656565;
  
  if(N > INT_MAX)
    {
      printf("Value %ld is bigger than integer range, it overflows\n", N);
    }
  else
    if(N < INT_MIN)
      {
	printf("Value %ld is smaller than integer range, it underflows\n", N);
      }
  else
    {
      itoa(N, buffer);
    }
  
  printf("Value: %ld\n", N);
  printf("Buffer : %s\n", buffer);
    
  return 0;
}
