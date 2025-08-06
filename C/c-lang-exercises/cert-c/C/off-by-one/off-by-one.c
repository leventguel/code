#include <string.h>
#include <stdio.h>
#include <stdlib.h>
#include <safeclib/safe_str_lib.h>

int main(void)
{
  char s1[] = "012345678"; 
  char s2[] = "0123456789";
  char *dest;
  
  int i;
  
  strcpy_s(s1, sizeof(s2), s2); /* UB s1 will be empty */
  /* it doesn't matter what the size argument is when dst is smaller than src */
  //strcpy_s(s2, sizeof(s2), s1); /* and this one truncates the string */
  
  dest = (char *)malloc(strlen(s2)+1);
  
  for (i=0; i < 12; i++)
    {
      dest[i] = s2[i];
    }
  
  dest[i] = '\0';
  
  printf("dest = %s\n", dest);
  
  /* ... */;
}
