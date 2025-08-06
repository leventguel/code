#include <stdio.h>
#include <stdlib.h>
#include <cs50.h>

#define ARRAY_SIZE 10

int main(void)
{
  int n, v, array[ARRAY_SIZE];


  for (n = 0; n < ARRAY_SIZE; n++)
    {
      v = get_int("Enter up to 10 integers: ");
      array[n] = v;
    }

  for (n = 0; n < ARRAY_SIZE; n++)
    {
      printf("%d ", array[n]);
    }
  printf("\n");

  exit(EXIT_SUCCESS);
}
