#include <ctype.h>
#include <stdio.h>

int main(void)
{
  char c = 'ÿ'; // extended character
  if (c == EOF) puts("end of file\n");
  if(isdigit((unsigned char)c))
    {
      puts("c is a digit\n");
    }
  return 0;
}
