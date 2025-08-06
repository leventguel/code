#include <stdio.h>
#include <limits.h>

int
main (void)
{

  for (unsigned int i = 10; i >= 1; --i)
    {
      printf ("%d\n", i);
    }

  unsigned ui = UINT_MAX;
  printf ("ui = %u\n", ui);
  ui++;
  printf ("ui = %u\n", ui);
  ui--;
  printf ("ui = %u\n", ui);
  //++ui;
  printf ("%u %u %u %u %u %u %u %u\n", 1 - UINT_MAX, 0 - UINT_MAX,
	  -1 - UINT_MAX, -2 - UINT_MAX, -UINT_MAX - 2, -UINT_MAX,
	  -UINT_MAX - 1, -UINT_MAX - 2);

  for (unsigned int i = 10; i - UINT_MAX >= i; --i)
    {
      printf ("%d %d %d %d %d %d\n", i, i - UINT_MAX, i - UINT_MAX - 1,
	      i - UINT_MAX - 2, i - UINT_MAX - 1 >= i, i - UINT_MAX - 2 >= i);
    }


  return 0;
}
