#include <stdio.h>

int
main ()
{

  char data[5][6];
  int i, j;
  char count = 0;
  char (*aptr)[6];
  char *dataptr;

  for (i = 0; i < 5; i++)
    {
      for (j = 0; j < 6; j++)
	{
	  data[i][j] = count++;
	}
    }

  aptr = data;

  for (i = 0; i < 5; i++)
    {
      printf ("Address of row %d = %p\n", i, (*aptr + i));
      dataptr = (*aptr + i * 6);

      for (j = 0; j < 6; j++)
	{
	  printf ("%d,%d = %p val = %d \n", i, j, dataptr, *(dataptr));
	  dataptr++;
	}
      printf ("\n");
    }
  return 0;
}
