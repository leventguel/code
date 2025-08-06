#include <stdio.h>

unsigned getbits (unsigned, unsigned, unsigned);

int main()
{
  unsigned number;
  unsigned position; // position to start from
  unsigned length; // how many bits
  unsigned result;
  
  scanf("%u %u %u", &number, &position, &length);

  result = getbits(number, position, length);

  printf("bits: %0b\n", number);
  printf("bitcount: %u\n", result);

  return 0;

}

unsigned getbits(unsigned x, unsigned p, unsigned n)
{
  return ( (x >> (p+1-n)) & ~(~0 << n) );
}
