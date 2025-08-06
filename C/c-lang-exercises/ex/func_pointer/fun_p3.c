#include <stdio.h>
#include <stdlib.h>

typedef int (*fptrOperation) (int, int);
typedef int (*operation) (int, int);
operation operations[128] = { NULL };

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
evaluateArray (char opcode, int n1, int n2)
{
  fptrOperation operation;
  operation = operations[opcode];
  return operation (n1, n2);
}

void
initializeOperationsArray ()
{
  operations['+'] = add;
  operations['-'] = subtract;
}

int
main ()
{
  initializeOperationsArray ();
  printf ("%d\n", evaluateArray ('+', 5, 6));
  printf ("%d\n", evaluateArray ('-', 5, 6));

  return EXIT_SUCCESS;
}
