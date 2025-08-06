/* The solution, in this case, depends on the intent of the programmer. If the intent is to modify the
 * value of array and have that modification persist outside the scope of init_array(), the desired 
 * behavior can be achieved by declaring array elsewhere and passing it as an argument to
 * init_array()
 */

#include <stddef.h>

void init_array(char *array, size_t len)
{
  /* Initialize array */
  return;
}

int main(void)
{
  char array[10];

 init_array(array, sizeof(array) / sizeof(array[0]));
/* ... */

 return 0;
}
