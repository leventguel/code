#include <stdio.h>

typedef int (*fptrToSingleInt) (int);
typedef int (*fptrToTwoInts) (int, int);

int
add (int n1, int n2)
{
  return n1 + n2;
}

int
main ()
{
  fptrToTwoInts fptrFirst = add;
  fptrToSingleInt fptrSecond = (fptrToSingleInt) fptrFirst;
  fptrFirst = (fptrToTwoInts) fptrSecond;
  printf ("%d\n", fptrFirst (5, 6));
}
