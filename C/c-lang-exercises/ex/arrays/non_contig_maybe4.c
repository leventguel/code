#include <stdio.h>
#include <stdlib.h>

const char rows = 3;
const char columns = 5;
size_t **matrix;

int main (void);
int
main ()
{
  matrix = malloc (rows * sizeof (size_t (*)[5]));
  char (*rowptr)[5];

  rowptr = malloc (columns * sizeof (size_t (*)[3]));

  for (rowptr = matrix; rowptr < matrix + i; rowptr++)
    {
      rowptr = (rowptr + i)[5];
      printf ("%d", *rowptr[i]);
    }

  //for (char i = 0; i < rows; i++)
  //{
  //      for (char j = 0; j < columns; j++)
  //  {
  //              matrix[i][j] = i+j;
  //              printf("%ld", matrix[i][j]);
  //  }
  //      printf("\n");
  //}

  free (matrix[0]);
  matrix[0] = NULL;
  free (matrix);
  matrix = NULL;


//      printf("%zu", sizeof(size_t **));
//      printf("%zu", sizeof(char *));
  return EXIT_SUCCESS;
}
