#include <stdio.h>

int (*arr)[4] = NULL;
int rows = 0;
int cols = 0;

void
display2DArray (arr, rows, cols)
     int (*arr)[4];
     int rows;
     int cols;
{
  int *dataptr = NULL;
  printf ("{");
  for (int i = 0; i < rows; i++)
    {
      printf (" { ");
      dataptr = (*arr + i * cols);
      for (int j = 0; j < cols; j++)
	{
	  printf ("%d ", *(dataptr));
	  dataptr++;
	}
      printf ("} ");
    }
  printf ("}\n");
}

int arr2d[2][4] = {
  {1, 2, 3, 4},
  {5, 6, 7, 8}
};

int
main ()
{
  display2DArray (arr2d, 2, 4);
}
