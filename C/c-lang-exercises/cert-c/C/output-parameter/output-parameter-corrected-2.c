/* 
 * In this compliant solution, the variable local has static storage duration; consequently, ptr can
 * be used to reference the local array within the rodent() function.
 *
 */

void squirrel_away(char **ptr_param)
{
  static char local[10];
  /* Initialize array */
  *ptr_param = local;
}

void rodent(void)
{
  char *ptr;
  squirrel_away(&ptr);
  /* ptr is valid in this scope */
}

int main(void)
{
  rodent();
  return 0;
}
