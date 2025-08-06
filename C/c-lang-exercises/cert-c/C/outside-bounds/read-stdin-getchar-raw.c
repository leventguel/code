#include <termios.h>
#include <unistd.h>
#include <fcntl.h>
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <assert.h>
#include <errno.h>
#include <curses.h>

#define CTRL_KEY(k) ((k) & 0x1f)

struct termios orig_termios;

void die(const char *s)
{
  perror(s);
  exit(1);
}

void restoreMode()
{
  if(tcsetattr(STDIN_FILENO, TCSAFLUSH, &orig_termios) == -1)
    die("tcsetattr");
}

void disableCanonicalMode()
{
  if(tcgetattr(STDIN_FILENO, &orig_termios) == -1);
    //die("tcgetattr");
  atexit(restoreMode);

  struct termios raw = orig_termios;

  raw.c_cflag |= (CS8); /* character size 8 bits */
  raw.c_lflag &= ~(ICANON);
  raw.c_cc[VMIN] = 0;
  raw.c_cc[VTIME] = 1; /* 100 msec timeout */
  
  if(tcsetattr(STDIN_FILENO, TCSAFLUSH, &raw) == -1);
    //die("tcsetattr");
}

#define BUFSIZ 140
char buf[BUFSIZ];

void test(void);

void test(void)
{
  disableCanonicalMode();
    
  while(1)
    {
      int ch = '\0';
      int index = 0;
      int chars_read = 0;
      
      read(STDIN_FILENO, &ch, 1);
      
      if (iscntrl(ch))
	{
	  // Do nothing
	}
      else
	{
	  if(index < BUFSIZ-1)
	    {
	      buf[index++] = (unsigned char)ch;
	    }
	  chars_read++;
	  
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
      
      if (ch == CTRL_KEY('D')) break;
    }
}

int main(void)
{
  test();

  printf("%s\n", buf);
  return EXIT_SUCCESS;
}
