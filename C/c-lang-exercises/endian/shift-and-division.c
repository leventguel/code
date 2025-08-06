#include <stdio.h>

int main(void)
{
  int a = -1;
  int c = a >> 1; /* c == -1 */
  int d = a / 2; /* d == 0 */

  printf("%d %d %d\n", a, c, d);
  return 0;
}
