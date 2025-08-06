int
foo (int i)
{
  int x[2];
  x[i] = 12;
  return x[i];
}

int
main ()
{
  return foo (2);
}
