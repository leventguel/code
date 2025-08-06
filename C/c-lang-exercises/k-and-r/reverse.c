#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void reverse(char s[])
{
  int c=0, i=0, j=0;

  for(i=0, j=strlen(s)-1; i<j; i++, j--)
    {
      c = s[i];
      s[i] = s[j];
      s[j] = c;
    }
}

int main(int argc, char *argv[])
{
  
  if(argc < 1)
    {
      fprintf(stderr, "not enough arguments!\n");
      exit(EXIT_FAILURE);
    }

  int i;
  for(i = 1; i < argc; i++)
    {
      if(argv[i] != NULL)
	reverse(argv[i]);
      printf("%s ", argv[i]);
    }
  printf("\n");
 
  return EXIT_SUCCESS;
}
