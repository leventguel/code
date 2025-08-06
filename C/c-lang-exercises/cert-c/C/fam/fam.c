#include <stdio.h>
#include <stdlib.h>

#ifdef DMALLOC
#include <dmalloc.h>
#endif

typedef struct
{
  size_t num;
  int data[];
}widget;

void *func(size_t array_size)
{
  /* heap object, auto variable, variable lifetime ends with func, but pointer still points to some heap object */
  widget *p = malloc(sizeof(widget) + sizeof(int) * array_size); 
  if (p == NULL)
    {
      return NULL;
    }

  p->num = array_size;
  for(size_t i = 0; i < p->num; ++i)
    {
      p->data[i] = 65;
    }
  return p;
}

int main(void)
{
  widget *pobj = func(3); /* capture the heap object pointer */

  for(int i = 0; i < 3; ++i)
    printf("%d ", pobj->data[i]);

  printf("\n");
  
  pobj->data[2] = '\0'; /* null terminate the array */

  /* print the null terminated array as a string
   * we see that the array is not traversed accross automatically even tho we treated it as a null terminated array like strings
   * why is that ?
   * have a look in compare.c 
   */
  
  printf("%s", &pobj->data);

  printf("\n");

  printf("%ls", &pobj->data);

  printf("\n");
  
  printf("%c%c%c", pobj->data[0],pobj->data[1], pobj->data[2]);

  printf("\n");
  
  /* so we have to use a loop
   * or declare the array above as of type char in the struct
   */
  
  for(int i = 0; i < 3; ++i)
    printf("%s", &pobj->data[i]);

  printf("\n");
  
  if( pobj != NULL)
    free(pobj);

  pobj = NULL;

  return 0;
}
