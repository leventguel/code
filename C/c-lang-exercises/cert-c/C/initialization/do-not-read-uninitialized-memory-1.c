#include <stdio.h>

void set_flag(int, int*);
int is_negative(int);

int main(void)
{
  printf("%d\n", is_negative(0));
  printf("%d\n", NULL==0);
  return 0;
}

void set_flag(int number, int *sign_flag)
{
  if(NULL == sign_flag)
    return;

  if(number > 0)
    *sign_flag=1;
  else
    if(number < 0)
      *sign_flag=-1;
}

int is_negative(int number)
{
  int sign;
  set_flag(number, &sign); /* here we are using uninitialized memory? */
  return sign < 0;
}
