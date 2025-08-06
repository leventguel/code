/* 
 * In this noncompliant code example, the function squirrel_away() stores a pointer to local variable
 * 'local' into a location pointed to by function parameter ptr_param. Upon the return of
 * squirrel_away(), the pointer ptr_param points to a variable that has an expired lifetime
 *
 */

void squirrel_away(char **ptr_param)
{
  char local[10];
  /* Initialize array */
  *ptr_param = local;
}

void rodent(void)
{
  char *ptr;
  squirrel_away(&ptr);
  /* ptr is live but invalid here */
}

int main(void)
{
  rodent();
  return 0;
}
