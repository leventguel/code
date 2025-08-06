#include <stdio.h>
#include <stdlib.h>

#define ARRAY_SIZE 10

struct wp_char{
  short wp_font;
  short wp_psize;
  char wp_cval;
} array[ARRAY_SIZE];

/*
 * type of the input function -
 * could equally have been declared above;
 * it returns a structure and takes no arguments.
 */

struct wp_char input_function(void);

int main(void)
{
  int input_count, low_index, high_index;

  for(input_count = 0; input_count < ARRAY_SIZE; input_count++)
    {
      array[input_count] = input_function();
      if(array[input_count].wp_cval == '\n')
	{
	  /*
	   * Leave the loop.
	   * not incrementing input_count means that the
	   * '\n' is ignored in the sort.
	   */
	  break;
	}
    }

  /* now a simple exchange sort */

  for(low_index = 0; low_index <= input_count-2; low_index++)
    {
      for(high_index = low_index+1; high_index <= input_count-1; high_index++)
	{
	  if(array[low_index].wp_cval > array[high_index].wp_cval)
	    {
	      /*
	       * Swap the two structures.
	       */

	      struct wp_char wp_tmp = array[low_index];
	      array[low_index] = array[high_index];
	      array[high_index] = wp_tmp;
	    }
	}
    }
  /* now print */
  for(low_index = 0; low_index < input_count; low_index++)
    {
      printf("%c %d %d\n", array[low_index].wp_cval,
	     array[low_index].wp_font,
	     array[low_index].wp_psize);
    }
  
  exit(EXIT_SUCCESS);
}

struct wp_char
input_function(void)
{
  struct wp_char wp_char;
  wp_char.wp_cval = getchar();
  wp_char.wp_font = 2;
  wp_char.wp_psize = 10;

  return(wp_char);
}
