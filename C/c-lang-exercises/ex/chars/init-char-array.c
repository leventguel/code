#include <stdio.h>
#include <string.h>

int
main ()
{

  char header[] = "Media Player";
  printf ("%s\n", header);

  char header2[13];
  strcpy (header2, "Media Player");
  printf ("%s\n", header2);

}
