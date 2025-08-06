#include <stdio.h>

int *arr1[] = {
  (int[])
  {0, 1, 2, 3},
  (int[])
  {4, 5},
  (int[])
  {6, 7, 8}, 0
};

int
main ()
{

  for (int j = 0; j < 3; j++)
    {
      for (int i = 0; i < 4; i++)
	{
	  printf ("arr1[%d][%d] Address: %p Value: %d\n",
		  j, i, &arr1[j][i], arr1[j][i]);
	}
      printf ("\n");
    }
}
