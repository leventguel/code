#include <stdio.h>
#include <string.h>

int main(void)
{
 char a[17];
 char b[17];
 char c[17];

 strncpy(a, "0123456789abcdef\0", sizeof(a));
 strncpy(b, "0123456789abcdef\0", sizeof(b));
 strcpy(c, a);
 /* ... */
 printf("%s\n", a);
 printf("%s\n", b);
 printf("%s\n", c);
}
