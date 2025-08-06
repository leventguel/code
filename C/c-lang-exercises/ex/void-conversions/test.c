#include <stdio.h>

int main(void)
{
  int i;
  int *ip;
  void *vp;

  ip = &i;

  vp = ip;
  ip = vp;

  if(ip != &i)
    {
      printf("Compiler error\n");
    }
}
