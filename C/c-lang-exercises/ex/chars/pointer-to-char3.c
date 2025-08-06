#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "../free/safe_free.h"

/* char *header; */
char *
f ()
{
  char *header = (char *) malloc (strlen ("Media Player") + 1);
  strcpy (header, "Media Player");
  return header;
  safeFree (header);
}

int
main ()
{

  printf ("%s\n", f ());
  return EXIT_SUCCESS;

}
