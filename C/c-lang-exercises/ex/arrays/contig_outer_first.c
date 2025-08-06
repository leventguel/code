#include <stdio.h>
#include <stdlib.h>

int rows = 2;
int columns = 5;

int **matrix = (int **) malloc (rows * sizeof (int *));
matrix[0] = (int *) malloc (rows * columns * sizeof (int));

int
main ()
{

  for (int i = 1; i < rows; i++)
    {
      matrix[i] = matrix[0] + i * columns;
    }

  for (int i = 1; i < rows; i++)
    {
      printf ("%d", matrix[i]);
    }
}
