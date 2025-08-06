/* In a two's complement number system, x &= (x-1) deletes the rightmost 1-bit in x. Explain why.
   Use this observation to write a faster version of bitcount. */

#include <stdio.h>
#include <stdlib.h>

// Function prototype for bitcount
int bitcount(int x);
// Function prototype to print binary of a given integer
void print_binary(unsigned x);

// Function that counts the number of 1-bit in the given integer
int bitcount(int x)
{
  int i;
  for (i = 0; x != 0; x &= (x-1))
    i++;
  return i;
}

// Function that prints binary of a given integer
void print_binary(unsigned x)
{
  int n = sizeof(x) * 8;
  for (int i = n-1; i >= 0; i--)
    {
      int curr_bit = (x >> i) & 1;
      printf("%d", curr_bit);
    }
  printf("\n");
}

int main(int argc, char *argv[argc+1])
{
  int mdefault=0;
  int test;

  if(argc < 2)
    fprintf(stderr, "provide a number\n");

  if(argc >= 2 && argv != NULL)
    {
      if(argv[1])
	{
	  test = atoi(argv[1]);
	}
      else
	{
	  test = mdefault;
	}

      printf("%d\n",bitcount(test));
      print_binary(test);
    }
}
