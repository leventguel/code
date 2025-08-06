#include <string.h>
#include <stdlib.h>

void f(const char *input_str) {
  size_t size = strlen(input_str) + 1;
  char *c_str = (char *)malloc(size);
  
  memcpy(c_str, input_str, size);
  
  /* ... */
  free(c_str);
  c_str = NULL;
  
  /* ... */
}

/*
 * In this noncompliant code example, input_str is copied into dynamically allocated memory 
 * referenced by c_str. If malloc() fails, it returns a null pointer that is assigned to c_str. 
 * When c_str is dereferenced in memcpy(), the program exhibits undefined behavior. Additionally, if
 * input_str is a null pointer, the call to strlen() dereferences a null pointer, also resulting in
 * undefined behavior. This code also violates ERR33-C. Detect and handle standard library errors
 */
