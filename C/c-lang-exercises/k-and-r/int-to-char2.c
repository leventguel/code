#include <stdio.h>
int main()
{
  int num = 71;
  char c[1];
  
  sprintf(c, "%c", num);
  printf("The character value is %s\n", c);
  
  return 0;
}
