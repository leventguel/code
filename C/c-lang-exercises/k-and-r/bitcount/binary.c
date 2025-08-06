/* In a two's complement number system, x &= (x-1) deletes the rightmost 1-bit in x. Explain why.
   Use this observation to write a faster version of bitcount. */

#pragma GCC diagnostic ignored "-Wmultichar"

#include <stdio.h>
#include <stdlib.h>
#include "convert.c"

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
  int i;
  int curr_bit;
  for (i = n-1; i >= 0; i--)
    {
      curr_bit = (x >> i) & 1;
      printf("%1d", curr_bit);
    }
  printf("\n");
  printf("index ladder\n");
  for(i = 31; i>=0; i--)
    {
      printf("%1d", i%10);
    }
  printf("\n");

  printf("hex: 0x%x", x);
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

      printf("bitcount: %d\n", bitcount(test));
      printf("binary representation:\n");
      print_binary(test);
    }
}
