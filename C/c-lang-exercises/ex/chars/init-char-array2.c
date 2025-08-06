#include <stdio.h>
#include <string.h>

int
main ()
{

  char header3[12];

/* not possible 
header3="Media Player";
printf("%s\n", header3);
*/

  header3[0] = 'M';
  header3[1] = 'e';
  header3[2] = 'd';
  header3[3] = 'i';
  header3[4] = 'a';
  header3[5] = ' ';
  header3[6] = 'P';
  header3[7] = 'l';
  header3[8] = 'a';
  header3[9] = 'y';
  header3[10] = 'e';
  header3[11] = 'r';
  header3[12] = '\0';

  printf ("%s\n", header3);

}
