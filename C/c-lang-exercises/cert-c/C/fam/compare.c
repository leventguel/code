#include <stdio.h>
#include <stdlib.h>
#include "convert.c"

#ifdef DMALLOC
#include <dmalloc.h>
#endif

//extern char *convertIntegerToChar(int);

int main(void)
{
  /* Malloc idiom:
   * T *p = malloc(sizeof *p) is more robust than T *p = malloc(sizeof (T)) 
   * because sizeof *p will always be the correct size of T and it prevents unnecessarily repeating the T (DRY principle). 
   * If sizeof (T) is used and later one of the T's is changed there will be a mismatch. 
   * T *p = malloc(sizeof *p) is more concise and easier to read, especially when T is a compound type.
   */

  int i;
  int *p = malloc(3 * sizeof *p);
  
  if( p != NULL )
    {
      for(i = 0; i < 3; ++i)
	{
	  p[i] = 65;
	}
    }
  
  for(i = 0; i < 3; ++i)
    printf("%d ", p[i]);
  
  printf("\n");

  for(i = 0; i < 3; ++i)
    printf("%s", &p[i]);
  
  printf("\n");

  for(i = 0; i < 3; ++i)
    printf("%c", p[i]);

  printf("\n");
  
  p[2] = 0; /* null terminate */
  
  printf("%ls", p);
  
  printf("\n");

  for(i = 0; i < 3; ++i)
    printf("%c", p[i]);

  printf("\n");

  for(i = 0; i < 3; ++i)
    printf("%s", &p[i]);

  printf("\n");
  
  printf("eigth:\n");
  printf("p: %s\n", (char*)&p[(char)0]);

  for(i = 0; i < 3; ++i)
    printf("%d ", p[i]);

  printf("\n");
  
  /* for an int only the first byte will be a char the rest will be null bytes
   * hence it won't traverse the array like a character array as intended
   * even when using (char*) casts
   */

  char *pp = malloc(3 * sizeof *pp);

  if(pp != NULL)
    {
      for(i = 0; i < 3; ++i)
	{
	  pp[i] = 65;
	}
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
    {
      for(i = 0; i < 3; ++i)
	{
	  p[i] = (char)65; /* one way of converting */
	  //sprintf(&p[0], "%c", p[i]); /* this would be UB, src and dst overlap */
	}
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
    {
      for(i = 0; i < 3; ++i)
	{
	  ap[i] = 65; /* no more need for a conversion as it's implicit now */
	  //sprintf(&ppp[i], "%c", p[i]); /* another way of converting */
	}
    }

  printf("ap: %s\n", ap);
  /* so after changing the overall type we had to reinitialize the array */
  /* char values in an int array will have wrong pointer offsets and there will still be null bytes around */
  
  char *ppp = malloc(3 * sizeof *ppp);

  if(ppp != NULL)
    {
      for(i = 0; i < 3; ++i)
	{
	  ppp[i] = 65; /* no need to convert as it's implicit now */
	}
    }
      
  printf("ppp: %s\n", ppp);

  p=calloc(3, sizeof *p);
  
  p = convertIntegerToChar(65);

  printf("last p: %s\n", p);

  printf("\n");
  
  int N = 65;
  char *pppp = calloc(3, sizeof *pppp);

  pppp = convertIntegerToChar(N);
  
  printf("pppp: %s\n", pppp); /* prints 65 */

  int *elem = (int*)convertIntegerToChar(N);

  printf("elem: %s\n", elem); /* prints 65 */

  /* prints 6 */
  printf("elem: %c%c%c%c\n", *(&elem[0]),*(&elem[1]),*(&elem[2]),*(&elem[3])); 

  if(pppp != NULL)
    {
      for(i = 0; i < 3; ++i)
	{
	  pppp[i] = *elem; /* ppp[i] only holds 1 byte and *elem accesses only 1 byte of the int */
	}
    }
  
  printf("pppp: %s\n", pppp); /* prints 666 */
  printf("elem: %s\n", elem); /* prints 65 */

  if(pppp != NULL)
    {
      for(i = 0; i < 3; ++i)
	{
	  pppp[i] = N; 
	}
    }
  
  printf("pppp: %s\n", pppp); /* prints AAA */
  printf("elem: %s\n", elem); /* prints 65 */

  printf("\n");
  
  pppp = calloc(3, sizeof *pppp);

  pppp = convertIntegerToChar(N);
  
  printf("pppp: %s\n", pppp);

  char *elem2 = convertIntegerToChar(N);

  printf("elem2: %s\n", elem2);
  printf("elem2: %c%c\n", elem2[0],elem2[1]);
  
  if(pppp != NULL)
    {
      for(i = 0; i < 3; ++i)
	{
	  pppp[i] = *elem2; 
	}
    }
  
  printf("pppp: %s\n", pppp);
  printf("elem2: %s\n", elem2);

  if(pppp != NULL)
    {
      for(i = 0; i < 3; ++i)
	{
	  pppp[i] = N; 
	}
    }
  
  printf("pppp: %s\n", pppp);
  printf("elem2: %s\n", elem2);
  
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
