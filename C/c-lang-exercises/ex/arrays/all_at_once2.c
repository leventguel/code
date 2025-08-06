#include <stdio.h>
#include <stdlib.h>

const int rows = 2;
const int columns = 5;

int
main ()
{

  int *matrix = (int *) malloc (rows * columns * sizeof (int));

  for (int i = 0; i < rows; i++)
    {
      for (int j = 0; j < columns; j++)
	{
	  *(matrix + (i * columns) + j) = i * j;
	}
    }

  for (int i = 0; i < rows; i++)
    {
      for (int j = 0; j < columns; j++)
	{
	  printf ("%d\n", *(matrix + (i * columns) + j));
	}
    }

}
