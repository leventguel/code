#include <stdio.h>

void display();

int main()
{
  display(); /* on first invocation of display() it's static variable will be initialized */
  display(); /* on second invocation of display() it's static variable will not be reinitialized */
}
void display()
{
  static int c = 1;
  c += 5;
  printf("%d  ",c);
}
