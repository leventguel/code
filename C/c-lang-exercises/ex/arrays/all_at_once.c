#include <stdio.h>
#include <stdlib.h>

const int rows = 2;
const int columns = 5;

int *matrix = (int *) malloc (rows * columns * sizeof (int));

int
main ()
{

  for (int i = 0; i < rows; i++)
    {
      for (int j = 0; j < columns; j++)
	{
	  *(matrix + (i * columns) + j) = i * j;
	}
    }
}
