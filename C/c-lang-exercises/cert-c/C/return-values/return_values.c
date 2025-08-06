/* In this noncompliant code sample, the function init_array() returns a pointer to a character
 * array with automatic storage duration, which is accessible to the caller
 */

char *init_array(void)
{
  char array[10];
  /* Initialize array */
  return array;
}
