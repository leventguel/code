/*
 * Because the input parameter directly influences the return value, and loop_function() returns
 * an object of type int *, the formal parameter v_pointer is redeclared to accept only an object
 * of type int *.
 *
 */

int *loop_function(int *v_pointer) {
  /* ... */
  return v_pointer;
}
void func(int *loop_ptr) {
  int *int_ptr = loop_function(loop_ptr);
  /* ... */
}
