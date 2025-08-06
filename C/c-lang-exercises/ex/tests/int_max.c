#include <stdio.h>
#include <limits.h>

int
main ()
{

  int a = INT_MAX;
  int b = INT_MAX / 10;
  int c = b * 10;
  int d = c + 7;
  int e = 8 / 10;
  int f = 22 / 10;
  int g = INT_MAX / 2;
  int h = g * 2;
  int i = h + 7;
  int j = 333;
  int k = j / 10;
  int l = 8888;
  int m = l / 10;

  printf
    ("INT_MAX: a=%d INT_MAX/10: b=%d INT_MAX/10*10: c=%d d=%d e=%d f=%d INT_MAX/2: g=%d INT_MAX/2*2: h=%d i=%d %d %d %d %d\n",
     a, b, c, d, e, f, g, h, i, j, k, l, m);
  return 0;
}
