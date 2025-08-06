#include <stdio.h>

void swap1 (int, int), (*func_ptr1) (int, int);
void swap2 (int *, int *), (*func_ptr2) (int *, int *);

int
main (void)
{
  func_ptr1 = NULL;
  func_ptr2 = NULL;
  int a = 21;
  int b = 17;

  func_ptr1 = swap1;

  if (a && b)
    {
      (*func_ptr1) (a, b);
    }
  printf ("main1: a=%d, b=%d\n", a, b);

  func_ptr2 = swap2;

  if (a && b)
    {
      (*func_ptr2) (&a, &b);
    }
  printf ("main2: a=%d, b=%d\n", a, b);

  return 0;
}

void
swap1 (int a, int b)
{
  if (a && b)
    {
      int t = a;
      a = b;
      b = t;
    }
  printf ("swap1: a=%d, b=%d\n", a, b);

}

void
swap2 (int *pa, int *pb)
{
  if (pa && pb)
    {
      int t = *pa;
      *pa = *pb;
      *pb = t;
    }
  printf ("swap2: a=%d, b=%d\n", *pa, *pb);

}
