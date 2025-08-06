#include <stdio.h>

int main(void)
{
  int V = 0xABCD;

  char c = *(char*)(&V);

  printf("%c\n", V);
  printf("%d\n", c);
  return 0;
}
