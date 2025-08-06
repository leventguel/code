#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <termios.h>
#include <unistd.h>

struct termios orig_termios;

void disableRawMode()
{
  tcsetattr(STDIN_FILENO, TCSAFLUSH, &orig_termios);
}

void enableRawMode()
{
  tcgetattr(STDIN_FILENO, &orig_termios);
  atexit(disableRawMode);
  
  struct termios raw = orig_termios;
  
  raw.c_cflag |= (CS8);
  raw.c_lflag &= ~(ICANON);
  raw.c_cc[VMIN] = 1;
  raw.c_cc[VTIME] = 1;
  
  tcsetattr(STDIN_FILENO, TCSAFLUSH, &raw);
}

int main()
{
  enableRawMode();

  while (1)
    {
      char c = '\0';
      read(STDIN_FILENO, &c, 1);
      
      if (iscntrl(c))
	{
	  //printf("%d\r\n", c);
	}
      else
	{
	  printf("%d ('%c')\r", c, c);
	}
      
      if ( c == 'q') break;
    }

  return 0;
}
