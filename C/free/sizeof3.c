#include <stdio.h>
#include <stdlib.h>
const char arr[] = "hello";
const char ar[20];
const char *cp = arr;
size_t count = 0;

main ()
{
  printf ("Size of arr %lu\n", (unsigned long) sizeof (arr));
  printf ("Size of cp %lu\n", (unsigned long) cp);
  printf ("Size of *cp %lu\n", (unsigned long) *cp);

  for (cp = &arr[0]; *cp != 0; cp++, count++)	/* alternative more efficient way of traversing an array in presence of */
    printf ("arr_count: %lu\n", count + 1);	/* size info, which in this case is absent again */
/* we can change that using the second array*/
/* and using a more efficient traversing */
/* ar[20] does not exist but using it's address is allowed by the standard */
  for (cp = &ar[0], count = 0; cp < &ar[20]; cp++, count++)
    printf ("ar_count: %lu\n", count + 1);

  cp = arr;
  count = 0;
  while (*cp != 0)
    {;
      cp++;
      count++;
    };				/* in the absence of size info we traverse the array by pointer until it's end */
  printf ("Size of *cp %lu\n", count + 1);	/* account for the last element which is '\0' */

  exit (EXIT_SUCCESS);
}
