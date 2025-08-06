#include <stdio.h>
#include <stdlib.h>

unsigned bitcount(unsigned);


int main()
{
  unsigned number;
  unsigned result;
  
  scanf("%u", &number);

  result = bitcount(number);

  printf("bits: %0b\n", number);
  printf("bitcount: %u\n", result);

  return 0;
  
}

unsigned bitcount(unsigned n)
{
  int bits;

  for(bits=0; n != 0; n >>= 1)
    if(n & 01)
      bits++;
  return(bits);
}
