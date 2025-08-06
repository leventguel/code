#include <stdio.h>
#include <stdlib.h>

int
main ()
{

  const int rows = 6;
  const int columns = 5;

  char **matrix = NULL;
  matrix = malloc (rows * sizeof (char *));

  matrix[0] = NULL;
  matrix[0] = malloc (rows * columns * sizeof (char));

  for (int i = 0; i < rows; i++)
    {
      for (int j = 0; j < columns; j++)
	{
	  matrix[i] = matrix[0] + i * j;
	}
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
}
