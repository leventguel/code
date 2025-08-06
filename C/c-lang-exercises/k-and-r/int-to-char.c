#include <stdio.h>
#include "convert.c"

#pragma GCC diagnostic ignored "-Wmultichar"

int main(void)
{
  int elem = 65;
  printf("%c\n", elem); /* prints A */

  int *elem2 = &elem;
  printf("%c\n", elem2[0]); /* prints A */

  int *elem3 = (int*)convertIntegerToChar(elem);
  printf("%c\n", elem3[0]); /* prints 6 */
  printf("%c\n", elem3[1]); /* empty */
  printf("%d\n", EOF); /* prints -1 */
  printf("%d\n", elem3[0]); /* prints 13622 */
  printf("%d\n", (('6'*256)+'5')-13622); /* prints 255 */
  printf("%d\n", 54*256+53-255); /* prints 13622 */
  printf("%d\n", 13877-13622); /* prints 255 */

  printf("%s\n", (char*)elem3); /* prints 65 only because of the cast */
  
  printf("sizeof: %ld\n", sizeof elem3[0]);

  printf("\n");
  char *elem4 = (char*)&elem;
  printf("%s\n", elem4);

  char c[2]; /* reserve for char + nullbyte */
  sprintf(c, "%c", elem); /* copies the null byte too */
  printf("%s\n", c); /* it's a character in a character array, that's whay '%s', '%c' will expect an int! */

  char elem5 = 65;
  printf("%c\n", elem5);

  printf("\n");

  int elem6 = 65;
  printf("%c\n", elem6);

  int elem7 = 65+'0';
  printf("%c\n", elem7-'0');

  printf("\n");
  
  int other = '65'; /* multi character constants are big endian */
  int *elem8 = &other;
  /* in a multi character constant only last element will get printed */
  printf("%d %c\n", other, elem8[0]); /* prints 13877 5 */
  printf("%d \n", '6'); /* prints 54 */
  printf("%d \n", '5'); /* prints 53 */
  printf("%d \n", ('6'*256)+'5'); /* prints 13877 */
  return 0;
}
