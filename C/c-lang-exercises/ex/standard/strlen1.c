#include <stdio.h>
#include <stdlib.h>

size_t (strlen) (const char *s)
{
  const char *sc;
  //wrong way
  for (sc = s; *sc != '\0'; ++sc)
    return (sc - s);
}

int
main (void)
{
  char *string = "abcde";
  printf ("%lu\n", strlen (string));
  return EXIT_SUCCESS;
}
