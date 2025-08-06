#include <stdio.h>

int
main ()
{

  int matrix[2][3] = { {1, 2, 3}, {4, 5, 6} };

  for (size_t i = 0; i < 2; i++)
    {
      printf ("&matrix[%ld]: %p sizeof(matrix[%ld]): %ld\n", i, &matrix[i], i,
	      sizeof (matrix[i]));
    }
}
