#include <stdio.h>
#include <string.h>
#include <stdlib.h>

/* char *header; */
char *header = (char *) malloc (strlen ("Media Player") + 1);
strcpy (header, "Media Player");

int
main ()
{
  printf ("%s\n", header);
  return EXIT_SUCCESS;
}
