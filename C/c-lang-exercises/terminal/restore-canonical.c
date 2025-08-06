#include <termios.h>
#include <unistd.h>
#include <stdlib.h>

#define CTRL_KEY(k) ((k) & 0x1f)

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
  
  raw.c_lflag &= ~(ICANON);
  tcsetattr(STDIN_FILENO, TCSAFLUSH, &raw);
}

int main()
{
  enableRawMode();
  char c;
  while (read(STDIN_FILENO, &c, 1) == 1 && c != CTRL_KEY('D'))
    {
      write(STDOUT_FILENO, "\x1b[1,1H", 6);
      write(STDOUT_FILENO, "\x1b[K", 4);
    }
  disableRawMode();
  return 0;
}
