#include <stdlib.h>
#include <stdio.h>

enum { OLD_SIZE = 10, NEW_SIZE = 20 };

int *resize_array(int *array, size_t count) {
  if (0 == count) {
    return 0;
  }
  int *ret = (int *)realloc(array, count * sizeof(int));
  
  if (!ret) {
    free(array);
    return 0;
  }
  return ret;
}

void func(void) {
  int *array = (int *)malloc(OLD_SIZE * sizeof(int));
  
  if (0 == array) {
    /* Handle error */
  }
  
  for (size_t i = 0; i < OLD_SIZE; ++i) {
    array[i] = i;
  }
  
  array = resize_array(array, NEW_SIZE);
  
  if (0 == array) {
    /* Handle error */
  }
  
  for (size_t i = 0; i < NEW_SIZE; ++i) {
    printf("%d ", array[i]);
  }
}

/* The realloc() function changes the size of a dynamically allocated memory object. 
 * The initial size bytes of the returned memory object are unchanged, but any newly added space is 
 * uninitialized, and its value is indeterminate. 
 * As in the case of malloc(), accessing memory beyond the size of the original object is undefined behavior 181.
 * It is the programmer’s responsibility to ensure that any memory allocated with malloc() and realloc() 
 * is properly initialized before it is used.
 */

/*
 * In this noncompliant code example, an array is allocated with malloc() and properly initialized.
 * At a later point, the array is grown to a larger size but not initialized beyond what the original array contained. 
 * Subsequently accessing the uninitialized bytes in the new array is undefined behavior. 
 */
