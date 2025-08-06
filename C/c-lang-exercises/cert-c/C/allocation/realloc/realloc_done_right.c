#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <assert.h>

enum { OLD_SIZE = 10, NEW_SIZE = 20 };

int *resize_array(int *array, size_t old_count, size_t new_count) {
  if (0 == new_count) {
    return 0;
  }
  int *ret = (int *)realloc(array, new_count * sizeof(int));
  
  if (!ret) {
    free(array);
    return 0;
  }

  if(new_count > old_count)
    memset(ret + old_count, 0, (new_count - old_count) * sizeof(int));
  
  return ret;
  free(array);
  array=NULL;
}

void func(void) {
  assert(OLD_SIZE > 0);
  assert(NEW_SIZE > 0);
  assert(NEW_SIZE >= OLD_SIZE);
  
  int *array = (int *)malloc(OLD_SIZE * sizeof(int));
  
  if (NULL == array) {
    /* Handle error */
    fprintf(stderr, "Something went wrong, got a null pointer!\n");
    exit(EXIT_FAILURE);
  }
  
  for (size_t i = 0; i < OLD_SIZE; ++i) {
    array[i] = i;
  }
  
  array = resize_array(array, OLD_SIZE, NEW_SIZE);
  
  if (NULL == array) {
    /* Handle error */
    fprintf(stderr, "Something went wrong, got a null pointer!\n");
    exit(EXIT_FAILURE);
  }
  
  for (size_t i = 0; i < NEW_SIZE; ++i) {
    printf("%d ", array[i]);
  }
  printf("\n");

  if(array)
    free(array);
  array=NULL;
}

int main(void)
{
  func();
  return(EXIT_SUCCESS);
}

/*
 * In this compliant solution, the resize_array() helper function takes a second parameter for the
 * old size of the array so that it can initialize any newly allocated elements
 */
