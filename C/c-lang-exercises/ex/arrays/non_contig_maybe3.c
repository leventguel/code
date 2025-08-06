#include <stdio.h>
#include <stdlib.h>

int **matrix = NULL;

int
main ()
{

  const int rows = 3;
  const int columns = 5;

  char **matrix = malloc (rows * sizeof (char *));

  matrix[0] = NULL;
  matrix[0] = malloc (columns * sizeof (char *));

  for (int i = 0; i < rows; i++)
    {
      matrix[i] = matrix[0] + i * columns;
    }

  for (int i = 0; i < rows; i++)
    {
      for (int j = 0; j < columns; j++)
	{
	  matrix[i][j] = i * j;
	  printf ("%d", matrix[i][j]);
	}
      printf ("\n");
    }

  free (matrix[0]);
  matrix[0] = NULL;
  free (matrix);
  matrix = NULL;
  return EXIT_SUCCESS;
}
