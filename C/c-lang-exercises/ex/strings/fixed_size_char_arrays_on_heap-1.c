#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAXSTRING 20 /* max no. of strings */
#define MAXLEN    20 /* max length of strings */

void print_array(const char *p_array[]);
void sort_array(const char *p_array[]);
char *next_string(void);

int main(void)
{
  /* leave room for null at end */
  char *p_array[MAXSTRING+1];

  /* storage for strings */
  char strings[MAXSTRING][MAXLEN];

  /* count of strings read */
  int nstrings;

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
  exit(EXIT_SUCCESS);
}

void print_array(const char *p_array[])
{
  int index;

  for(index = 0; p_array[index] != 0; index++)
    {
      printf("%s\n", p_array[index]);
    }
}

void sort_array(const char *p_array[])
{
  int compare_value, low_index, high_index;
  const char *temporary;

  for(low_index = 0; p_array[low_index] != 0 &&
	p_array[low_index+1] != 0; low_index++)
    {
      for(high_index = low_index+1; p_array[high_index] != 0; high_index++)
	{
	  compare_value = strcmp(p_array[high_index], p_array[low_index]);
	  if(compare_value >= 0)
	    continue;
	  /* swap strings */
	  temporary = p_array[high_index];
	  p_array[high_index] = p_array[low_index];
	  p_array[low_index] = temporary;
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
      
      return(destination);
    }
  free(destination);
  destination = NULL;
}
