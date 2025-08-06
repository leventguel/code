#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define LINE_MAX 140
char buf[LINE_MAX];

void test(void)
{
  int ch;
  char *p;
  
  if (fgets(buf, sizeof(buf), stdin)) {
    /* fgets succeeds, scan for newline character */
    p = strchr(buf, '\n');
    if (p)
      {
	*p = '\0';
      }
    
    else
      {
	/* newline not found, flush stdin to end of line */
	while (((ch = getchar()) != '\n') && !feof(stdin) && !ferror(stdin));
      }
  }
  
  else
    {
      /* fgets failed, handle error */
      fprintf(stderr, "fgets failed!\n");
    }
}

int main(void)
{
  test();
  printf("%s\n", buf);
  return EXIT_SUCCESS;
}
