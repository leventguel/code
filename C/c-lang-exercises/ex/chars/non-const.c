#include <stdio.h>
#include <stdlib.h>

int
main ()
{
  char *tabHeader = "Sound";
  *tabHeader = 'L';
  printf ("%s\n", tabHeader);	/* Displays "Lound" */
  return EXIT_SUCCESS;
}
