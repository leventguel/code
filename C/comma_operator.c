#include <stdio.h>

int
main (void)
{
  int x, y;

  printf ("x=%d, y=%d\n", x, y);
  printf ("x=%d, y=%d\n", x = (y += 4, 8), y);
  /* much clearer */
  x = y = 0;
  printf ("x=%d\n", x = 8);
  printf ("y=%d\n", y += 4);
  return 0;
}
