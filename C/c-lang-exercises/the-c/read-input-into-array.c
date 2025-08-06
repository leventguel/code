#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define LINELNG 100 /* max length of input line */

int main(void)
{
  char in_line[LINELNG];
  char *cp;
  int c;

  cp = in_line;

  printf("input has to be less than 100 characters long!\n");
  printf("to stop: type \"stop\" verbatim\n");
  while((c = getc(stdin)) != EOF)
    {
      if(cp == &in_line[LINELNG-1] || c == '\n')
	{
	  /*
	   * Insert end of line marker
	   */
	  *cp = 0;

	  if((strcmp(in_line, "stop")) == 0)
	    exit(EXIT_SUCCESS);
	  else
	    printf("line was %ld characters long\n",
		   (long)(cp-in_line));
	  cp = in_line;
	}
      else
	*cp++ = c;
    }
  exit(EXIT_SUCCESS);
}
