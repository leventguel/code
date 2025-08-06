#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char *argv[])
{
  int i = 0;
  char buff[128] = {0};
  char *arg1 = NULL;

  /* Do not assume that argv[0] cannot be null */
  const char * const name = argv[0] ? argv[0] : "";
  char *prog_name = (char *)malloc(strlen(name) + 1);

  if (prog_name != NULL)
    {
      strcpy(prog_name, name);
      prog_name += '\0'; /* null terminate the string */
    }
  
  arg1 = argv[1];

  if (argc == 1) /* program name is always argument 0, so argc is almost always 1 and argv[0] will be the program name */
    {
      puts("No arguments");
      exit(EXIT_FAILURE);
    }

  if(strlen(argv[1]+1) > 127) /* strlen is always without the terminating '\0'
			       * above array has 128 elements but the last one is for the terminating '\0' */
    {
      puts("Outside Bounds!");
      exit(EXIT_FAILURE);
    }
  
  while (arg1 != NULL && buff != NULL && arg1[i] != '\0')
    {
      buff[i] = arg1[i];
      i++;
    }

  if(buff != NULL) /* check that we arent trying to assign to something non existent or garbage ! */
    buff[i] = '\0'; /* null terminate the array */
  
  if(buff != NULL)
    printf("buff = %s\n", buff); /* check that we arent trying to access garbage ? */

  if(prog_name != NULL)
    printf("program_name: %s\n", prog_name);
  
  return EXIT_SUCCESS;
}
