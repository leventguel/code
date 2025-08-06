#include <string.h>
#include <stdio.h>

int main()
{
  int i = 247593;
  char str[10];

  sprintf(str, "%d", i);
  // Now str contains the integer as characters
  printf("%s\n", str);
} 
