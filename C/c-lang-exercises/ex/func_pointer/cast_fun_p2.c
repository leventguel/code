#include <stdio.h>

typedef int (*fptrToSingleInt) (int);
typedef int (*fptrToTwoInts) (int, int);
typedef void (*fptrBase) ();

int
add (int n1, int n2)
{
  return n1 + n2;
}

int
main ()
{
  fptrBase basePointer;
  fptrToTwoInts fptrFirst = add;
  basePointer = (fptrToSingleInt) fptrFirst;
  fptrFirst = (fptrToTwoInts) basePointer;
  printf ("%d\n", fptrFirst (5, 6));
}
