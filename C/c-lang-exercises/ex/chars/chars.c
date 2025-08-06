#include <stdio.h>

int
main ()
{

  printf ("sizeof(char):\non this platform chars are unsigned\n");
  printf ("and size of the type \"char\" is always %ld\n", sizeof (char));
  printf ("sizeof('a'):\non this platform chars are unsigned\n");
  printf ("and the size of a character literal is\nan integer == %ld\n",
	  sizeof ('a'));
}
