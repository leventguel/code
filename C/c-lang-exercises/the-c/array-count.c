#include <stdio.h>
#include <stdlib.h>

#define ARRAY_SIZE 20

int main(void)
{
  int array[ARRAY_SIZE], i = 0;
  int *ap = NULL;
  int *beg = NULL, *end = NULL;

  for(ap = &array[0], i; ap < array[ARRAY_SIZE], i < ARRAY_SIZE; ap++, i++)
    {
      *ap = i;
      printf("array[%d] now = %d\n", i, array[i]);
    }

  beg=end=array; /* address of first element */

  while(end != &array[ARRAY_SIZE])
    {
      printf("Difference: %ld\n", (long)(end-beg));
      end++;
    }

  exit(EXIT_SUCCESS);
}
