#include <stdio.h>
#include <stdlib.h>

const int rows = 2;
const int columns = 5;

int *matrix = NULL;

void fun (void);

void
fun (void)
{
  int *matrix = (int *) malloc (rows * columns * sizeof (int));
}

int
main ()
{

  fun ();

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

  free (matrix);
  matrix = NULL;

}
