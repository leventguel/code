// gcc -g main.c -o prog

#include <stdio.h>
#include <stdlib.h>
#include <time.h>

typedef struct array
{
  // Actual "member variables"
  size_t size;
  int *data;

  // Pointer to 'self'
  // In other languages called 'this'
  struct array *self;

  // "Member functions" or "methods" that we implement
  // from scratch.
  // Could embed these in another struct to change behaviour
  // of different functions

  void (*pfnSet) (struct array *, size_t, int);
  int (*pfnGet) (struct array *, int);
  
} array_t;

// Retrieve data
int Get_array_t(array_t *self, int index)
{
  return self -> data[index];
}

void Set_array_t(array_t *self, size_t index, int value)
{
  if( self == NULL)
    {
      return;
    }

  if((int)index >= 0 && index < self->size)
    {
      self->data[index] = value;
    }
}


// Array Constructor
// Sometimes abbreviated 'ctor'
array_t *make_array(size_t capacity)
{
  array_t *newArray = (array_t*)malloc(sizeof(array_t));
  // Store the pointer back to the memory that holds
  // our actual object
  newArray->self = newArray;
  newArray->data = (int*)malloc(sizeof(int)*capacity);
  newArray->size = capacity;

  // Set up the function pointers
  newArray->pfnSet = Set_array_t;
  newArray->pfnGet = Get_array_t;

  return newArray;
}

// Array Desctructor
// Sometimes abbreviated 'dtor'
void destroy_array(array_t *self)
{
  free(self->data);
  self->data = NULL;
  free(self);
  self = NULL;
}

int main()
{
  array_t *test = make_array(10);

  // Set all the values
  for(size_t i = 0; i < test->size; i++)
    {
      test->pfnSet(test->self, i, i);
    }

  // Retrieve all of the values
  for(size_t i = 0; i < test->size; i++)
    {
      printf("%d\n", test->pfnGet(test->self, i));
    }

  destroy_array(test);

  return 0;
}
