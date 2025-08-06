#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAXSTRING 20 /* max no. of strings */
#define MAXLEN    50 /* max length of strings */

void print_array(const char **p_array);
void sort_array(const char **p_array);
char *next_string(void);

int main(void)
{
  const char **p_array;
  
  /* count of strings read */
  int nstrings;

  /* allocate space for p_array with room for terminating char */
  p_array = (const char**)malloc(sizeof(char *[MAXSTRING+1]));
  if(p_array == 0)
    {
      printf("No memory\n");
      exit(EXIT_FAILURE);
    }
  
  nstrings = 0;
  
  while(nstrings < MAXSTRING &&
	(p_array[nstrings] = next_string()) != 0)
    {
      nstrings++;
    }
  
  /* terminate p_array */
  
  p_array[nstrings] = 0;
  
  sort_array(p_array);
  print_array(p_array);
  free(p_array);
  p_array =NULL;
  exit(EXIT_SUCCESS);
}

void print_array(const char **p_array)
{
  while(*p_array)
    {
      printf("%s\n", *p_array++);
    }
}

void sort_array(const char **p_array)
{
  const char **low_pointer = NULL, **high_pointer = NULL, *temporary = NULL;
  
  for(low_pointer = p_array; *low_pointer != 0 && *(low_pointer+1) != 0; low_pointer++)
    {
      for(high_pointer = low_pointer+1; *high_pointer != 0; high_pointer++)
	{
	  if(strcmp(*high_pointer, *low_pointer) >= 0)
	    continue;
	  /* swap strings */
	  temporary = *high_pointer;
	  *high_pointer = *low_pointer;
	  *low_pointer = temporary;
	}
    }
}

char *next_string(void)
{
  char *character_pointer, *destination;
  int character;

  destination = (char*)malloc(MAXLEN);
  if(destination != 0)
    {
      character_pointer = destination;
      while((character = getchar()) != '\n' && character != EOF)
	{
	  if(character_pointer - destination < MAXLEN - 1)
	    *character_pointer++ = character;
	}
      *character_pointer = 0;
      
      if(character == EOF && character_pointer == destination)
	return(0);
    }
  return(destination);
  free(destination);
  destination = NULL;
}
