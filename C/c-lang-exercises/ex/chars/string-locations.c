#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "../free/safe_free.h"

char *globalHeader = "Chapter";
char globalArrayHeader[] = "Chapter";

void
displayHeader ()
{
  static char *staticHeader = "Chapter";
  char *localHeader = "Chapter";
  static char staticArrayHeader[] = "Chapter";
  char localArrayHeader[] = "Chapter";
  char *heapHeader = (char *) malloc (strlen ("Chapter") + 1);
  strcpy (heapHeader, "Chapter");
  safeFree (heapHeader);
}

int
main ()
{

  printf ("%s\n", displayHeader);
  return EXIT_SUCCESS;

}
