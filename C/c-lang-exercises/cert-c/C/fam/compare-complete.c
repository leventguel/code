#include <stdio.h>
#include <stdlib.h>

char *convertIntegerToChar(int N)
{
 
  // Count digits in number N
  int m = N;
  int digit = 0;
  while (m) {
 
    // Increment number of digits
    digit++;
 
    // Truncate the last
    // digit from the number
    m /= 10;
  }
 
  // Declare char array for result
  char* arr;
 
  // Declare duplicate char array
  char arr1[digit];
 
  // Memory allocation of array
  arr = (char*)malloc(digit);
 
  // Separating integer into digits and
  // accommodate it to character array
  int index = 0;
  while (N) {
 
    // Separate last digit from
    // the number and add ASCII
    // value of character '0' is 48
    arr1[++index] = N % 10 + '0';
 
    // Truncate the last
    // digit from the number
    N /= 10;
  }
 
  // Reverse the array for result
  int i;
  for (i = 0; i < index; i++) {
    arr[i] = arr1[index - i];
  }
 
  // Char array truncate by null
  arr[i] = '\0';
 
  // Return char array
  return (char*)arr;
}


int main(void)
{
  /* Malloc idiom:
   * T *p = malloc(sizeof *p) is more robust than T *p = malloc(sizeof (T)) 
   * because sizeof *p will always be the correct size of T and it prevents unnecessarily repeating the T (DRY principle). 
   * If sizeof (T) is used and later one of the T's is changed there will be a mismatch. 
   * T *p = malloc(sizeof *p) is more concise and easier to read, especially when T is a compound type.
   */

  int *p = malloc(3 * sizeof *p);
  
  if( p != NULL )  
    for(int i = 0; i < 3; ++i)
      {
	p[i] = 65;
      }
  
  for(int i = 0; i < 3; ++i)
    printf("%d ", p[i]);
  
  printf("\n");
  
  for(int i = 0; i < 3; ++i)
    printf("%s", &p[i]);
  
  printf("\n");

  for(int i = 0; i < 3; ++i)
    printf("%c", p[i]);

  printf("\n");
  
  p[2] = 0; /* null terminate */
  
  printf("%ls", p);
  
  printf("\n");

  for(int i = 0; i < 3; ++i)
    printf("%c", p[i]);

  printf("\n");

  for(int i = 0; i < 3; ++i)
    printf("%s", &p[i]);

  printf("\n");
  
  printf("eigth:\n");
  printf("p: %s\n", (char*)&p[(char)0]);

  for(int i = 0; i < 3; ++i)
    printf("%d ", p[i]);

  printf("\n");
  
  /* for an int only the first byte will be a char the rest will be null bytes
   * hence it won't traverse the array like a character array as intended
   * even when using (char*) casts
   */

  char *pp = malloc(3 * sizeof *pp);

  if(pp != NULL)
    for(int i = 0; i < 3; ++i)
      {
	pp[i] = 65;
      }
  
  printf("pp: %s\n", &pp[0]);

  pp[2] = 0;
  
  printf("pp: %s\n", &pp[0]);

  printf("\n");

  /* the array has ints */
  p[0]=(p[0]+'0');
  p[1]=(p[1]+'0');
  p[2]='\0';
  if(p != NULL)
    for(int i = 0; i < 3; ++i)
      {
  	p[i] = (char)65; /* one way of converting */
  	//sprintf(&p[0], "%c", p[i]); /* this would be UB, src and dst overlap */
      }


  printf("here p: %s\n", p);
  printf("p: %s\n", (char*)p);
  printf("widening p: %ls\n", p); /* why do we need '%ls' here ? */
  
  /* even tho we converted individual elements to char the overall array type is still of type int* */
  /* casting didn't help here */

  char *ap = (char*)p;
  printf("copy of p as ap: %s\n", ap);
  /* so changing overall array type doesn't help either */
  /* first off the copy just points to the same memory area as p was pointing to
   * so nothing in that memory area has changed
   * and also the overlaying type does not dictate new offsets into already existing elements
   */

  if(ap != NULL)
    for(int i = 0; i < 3; ++i)
      {
	ap[i] = 65; /* no more need for a conversion as it's implicit now */
	//sprintf(&ppp[i], "%c", p[i]); /* another way of converting */
      }

  printf("ap: %s\n", ap);
  /* so after changing the overall type we had to reinitialize the array */
  /* char values in an int array will have wrong pointer offsets and there will still be null bytes around */
  
  char *ppp = malloc(3 * sizeof *ppp);

  if(ppp != NULL)
    for(int i = 0; i < 3; ++i)
      {
	ppp[i] = 65; /* no need to convert as it's implicit now */
      }

  printf("ppp: %s\n", ppp);

  p = convertIntegerToChar(65);

  printf("last p: %s\n", p);

  int N = 65;
  char *pppp = calloc(3, sizeof *pppp);
  pppp = convertIntegerToChar(N);
  
  printf("pppp: %s\n", pppp);

  if(pppp != NULL)
    for(int i = 0; i < 3; ++i)
      {
	printf("%c", pppp[i]); 
      }

  printf("\n");
  
  if(p)
    free(p);

  if(pp)
    free(pp);

  if(ppp)
    free(ppp);

  if(pppp)
    free(pppp);
  
  p  = NULL;
  pp = NULL;
  ppp = NULL;
  pppp = NULL;

  /* as ap is just a copy of p we don't free it otherwise UB (double free) */
  ap = NULL;
  
  return EXIT_SUCCESS;
}
