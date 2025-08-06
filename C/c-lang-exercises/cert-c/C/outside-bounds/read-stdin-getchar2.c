#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <assert.h>

#define BUFSIZ 140
char buf[BUFSIZ];

void test(void);

void test(void)
{
  int ch;
  int index = 0;
  int chars_read = 0;

  do
    {
      setvbuf(stdin, (char*)NULL, _IOFBF, 0);
      ch = fgetc(stdin);
      if(index < BUFSIZ-1)
	{
	  buf[index++] = (unsigned char)ch;
	}
      chars_read++;
      fflush(stdin);
    } while(((ch != '\n') && !ferror(stdin) && !feof(stdin))); /* end while */
    
  buf[index] = '\0'; /* null-terminate */
  
  if(feof(stdin))
    {
      /* Handle EOF */
      fprintf(stderr, "\nFell thru EOF: %d\n", feof(stdin));
      exit(EXIT_FAILURE);
    }

  if(ferror(stdin))
    {
      /* Handle Error */
      fprintf(stderr, "Got error!: %d\n", ferror(stdin));
      exit(EXIT_FAILURE);
    }

  if(chars_read > index)
    {
      /* handle truncation */
      fprintf(stderr, "Truncation occured!: %d\n", chars_read > index);
      exit(EXIT_FAILURE);
    }
}

int main(void)
{
  test();
  printf("%s\n", buf);
  return EXIT_SUCCESS;
}
