#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
  
  if(argc)
    printf("%d\n", argc);

  if(argv)
    printf("%s\n", *argv);

  printf("argc is not 0 and '%s' is not NULL. \n", argv[0]);
  
  return EXIT_SUCCESS;
}
