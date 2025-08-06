#include <stdio.h>
#include <stdlib.h>

const char rows = 3;
const char columns = 5;
size_t **matrix = NULL;

void fun (void);
void
fun ()
{
  matrix = malloc (rows * sizeof (size_t *));
}

int main (void);
int
main ()
{

  fun ();

  matrix[0] = NULL;
  matrix[0] = malloc (columns * sizeof (char) + 3);

  //for (size_t i = 0; i < rows; i++)
  //{
  //    //matrix[i] = matrix[0] + i * columns;
  //              matrix[i]=matrix[0]+i*columns;
  //              printf("rows: %ld\n", *matrix[i]);
  //}
  //printf("\n");

  for (size_t i = 0; i < rows; i++)
    {
      for (size_t j = 0; j < columns; j++)
	{
	  matrix[i] = matrix[0] + i * columns;
	  matrix[i][j] = matrix[0][0] + i + j;
	  printf ("%ld", matrix[i][j]);
	}
      printf ("\n");
    }

  free (matrix[0]);
  matrix[0] = NULL;
  free (matrix);
  matrix = NULL;

//      printf("%zu", sizeof(size_t **));
//      printf("%zu", sizeof(char *));
  return EXIT_SUCCESS;
}
