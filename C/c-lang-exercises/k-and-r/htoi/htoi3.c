#include <stdio.h>
#include <string.h>
#include <math.h>

int htoi(char s[]);

int main(void) {
  char s[1000] = "FFF\0";

  printf("%d\n", htoi(s));
}

int htoi(char s[]) {
  int total;
  int power;
  int base;
  int i;

  power = 0;
  base = 16;
  total = 0;
  i = strlen(s);
  printf("%d\n", i);
  while (i >= 0) {
    --i;

    if (s[i] >= '0' && s[i] <= '9') {
      total = (s[i] - '0') * pow(base, power) + total;
    } else if (s[i] >= 'A' && s[i] <= 'F') {
      total = (s[i] - 'A' + 10) * pow(base, power) + total;
    } else if (s[i] >= 'a' && s[i] <= 'f') {
      total = (s[i] - 'a' + 10) * pow(base, power) + total;
    }

    ++power;
  }

  return total;
}
