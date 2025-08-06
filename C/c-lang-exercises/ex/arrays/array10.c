#include <stdio.h>

void
display2dArray (int arr[][5], size_t rows)
{
  for (size_t i = 0; i < rows; i++)
    {
      for (size_t j = 0; j < 5; j++)
	{
	  printf ("%d", arr[i][j]);
	}
      printf ("\n");
    }
}

int
main ()
{

  int matrix[2][5] = {
    {1, 2, 3, 4, 5},
    {6, 7, 8, 9, 10}
  };

//for (size_t i=0; i<2; i++) {
//      for(size_t j=0; j<5; j++) {
//      printf("&matrix[%ld][%ld] Address: %p Value: %d\n",
//              i,j,&matrix[i][j],matrix[i][j]);
//              }
//      }
  display2dArray (matrix, 2);
}
