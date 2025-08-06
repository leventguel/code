#include <string.h>
#include <stdio.h>
#define MAXTOKENS       128

int main(void) {
        char s[512], *p, *tokens[MAXTOKENS];
        char *last;
        int i = 0;

	snprintf(s, sizeof(s), "cat dog horse cow");
	
        for ((p = strtok_r(s, " ", &last)); p;
	     (p = strtok_r(NULL, " ", &last))) {
	  if (i < MAXTOKENS - 1)
	    tokens[i++] = p;
        }
        tokens[i] = NULL;
	
        for (int i=0; tokens[i]; i++)
	  printf("%s\n", tokens[i]);
}
