#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define GROW_BY 10 /* strings grow by 10 chars */

int main(void)
{
  char *string_pointer = NULL, *next_pointer = NULL, *temporary_pointer = NULL;

  int character = 0, need = 0 , characters_read = 0;

  if(GROW_BY < 2)
    {
      fprintf(stderr,
	      "Growth constant too small\n");
      exit(EXIT_FAILURE);
    }

  string_pointer = (char*)malloc(GROW_BY);

  if(string_pointer == NULL)
    {
      fprintf(stderr,
	      "No initial store!\n");
      exit(EXIT_FAILURE);
    }

  next_pointer = string_pointer;

  characters_read = 0;

  while((character = getchar()) != EOF)
    {
      /*
       * Completely restart each new line.
       * There will always be room for the
       * terminating zero in the string,
       * because of the check further down,
       * unless GROW_BY is less than 2,
       * and that has already been checked.
       */

      if(character == '\n')
	{
	  /* indicate end of line */
	  *next_pointer = 0;
	  printf("%s\n", string_pointer);
	  free(string_pointer);

	  characters_read = 0;

	  string_pointer = (char*)malloc(GROW_BY);
	  if(! string_pointer)
	    {
	      fprintf(stderr,
		      "No initial store!\n");
	      exit(EXIT_FAILURE);
	    }
	  
	  next_pointer = string_pointer;
	  continue;
	}

      /*
       * Have we reached the end of the current
       * allocation ?
       */

      if(characters_read == GROW_BY-1)
	{
	  *next_pointer = 0; /* mark end of string */
	  /*
	   * use pointer subtraction
	   * to find length of
	   * current string.
	   */

	  need = next_pointer - string_pointer + 1;

	  temporary_pointer = (char*)malloc(need+GROW_BY);

	  if(temporary_pointer == NULL)
	    {
	      fprintf(stderr,
		      "No more store!\n");
	      exit(EXIT_FAILURE);
	    }

	  /*
	   * Copy the string using library.
	   */

	  strcpy(temporary_pointer, string_pointer);
	  free(string_pointer);

	  string_pointer = temporary_pointer;
	  free(temporary_pointer);
	  temporary_pointer = NULL;
	  
	  /*
	   * and reset next_pointer, character count
	   */

	  next_pointer = string_pointer + need - 1;
	  characters_read = 0;
	}

      /*
       * Put character at end of current string.
       */

      *next_pointer++ = character;
      characters_read++;

    }

  /*
   * EOF - but do unprinted characters exist ?
   */

  if(string_pointer - next_pointer)
    {
      *next_pointer = 0;
      fprintf(stderr,
	      "Incomplete last line!\n");
      printf("%s\n", string_pointer);
    }

  if(temporary_pointer)
    free(temporary_pointer);
  temporary_pointer = NULL;

  if(string_pointer)
    free(string_pointer);
  string_pointer = NULL;
  
  exit(EXIT_SUCCESS);

}
