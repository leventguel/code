#include <stdio.h>

int
main ()
{
  int x[3][4];

  for (int i = 0; i <= 2; i++)
    {
      for (int j = 0; j <= 3; j++)
	{
	  x[i][j] = i * j;

	  printf ("%d ", x[i][j]);
	}

      printf ("\n");
    }
}
