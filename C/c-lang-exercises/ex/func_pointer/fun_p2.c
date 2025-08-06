#include <stdio.h>
#include <stdlib.h>

typedef int (*fptrOperation2) (int, int);
typedef int (*fptrOperation1) (int);

int
square (int n)
{
  return n * n;
}

int
add (int n1, int n2)
{
  return n1 + n2;
}

int
subtract (int n1, int n2)
{
  return n1 - n2;
}

int
compute1 (fptrOperation2 operation, int n1, int n2)
{
  return operation (n1, n2);
}

int
compute2 (fptrOperation1 operation, int n)
{
  return operation (n);
}

fptrOperation2
op_select (char opcode)
{
  switch (opcode)
    {
    case '+':
      return add;
    case '-':
      return subtract;
    }
}

int
evaluate (char opcode, int n1, int n2)
{
  fptrOperation2 operation = op_select (opcode);
  return operation (n1, n2);
}

int
main ()
{

  int n = 8;

  printf ("%d squared is %d\n", n, compute2 (square, n));
  printf ("%d\n", evaluate ('+', 5, 6));
  printf ("%d\n", evaluate ('-', 5, 6));

  return EXIT_SUCCESS;
}
