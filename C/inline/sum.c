/* either compile with gcc -S for .s output or use gcc -m32 -Wall -Wextra -o <prgname> <prgsource.c> on 64bit machines */

#include <stdio.h>

int sum(int op1, int op2);

int main (void)
{
  int op1 = 50, op2 = 50;

  printf("%d + %d = %d\n", op1, op2, sum(op1, op2));
  return 0;
}

/* either use ";" or "/n" or "/r/n" in your assembly instructions end */ 
asm(
    " sum: ;"
    " pushl %ebp ;"
    " movl %esp, %ebp ;"
    " movl 8(%ebp), %eax ;"
    " addl 12(%ebp), %eax ;"
    " movl %ebp, %esp ;"
    " popl %ebp ;"
    " ret ;"
    );
