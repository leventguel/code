#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <termios.h>
#include <unistd.h>

#define CTRL_KEY(k) ((k) & 0x1f)

struct termios orig_termios;

void getOrigMode()
{
  tcgetattr(STDIN_FILENO, &orig_termios);
  tcgetattr(STDOUT_FILENO, &orig_termios);
  tcgetattr(STDERR_FILENO, &orig_termios);
}

void restoreOrigMode()
{
  getOrigMode();
  tcsetattr(STDIN_FILENO, TCSANOW, &orig_termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &orig_termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &orig_termios);
}

void disableCanonicalMode()
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_lflag &= ~(ICANON);
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void setRawMode()
{
  cfmakeraw(&orig_termios);
}

void setCanonicalMode()
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_iflag |= (IGNBRK|BRKINT|PARMRK|ISTRIP
                                |INLCR|IGNCR|ICRNL|IXON);
  termios.c_oflag |= OPOST;
  termios.c_lflag |= (ECHO|ECHONL|ICANON|ISIG|IEXTEN);
  termios.c_cflag |= (CSIZE|PARENB);
  termios.c_cflag |= (CS8);
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void enableCanonicalMode()
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_lflag |= (ICANON);

  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void disableEchoMode()
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_lflag &= ~(ECHO);
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void enableEchoMode()
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_lflag |= (ECHO);
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void enable8BitClean()
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_lflag |= (CS8);
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void disable8BitClean()
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_lflag &= ~(CS8);
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void pollingReadMode()
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  /* [VMIN,VTIME] = [0,0] == polling read, 
   *              = [pos,0] == blocking read, 
   *              = [0,pos] == read with timeout, 
   *              = [pos,pos] == read with interbyte timeout
   */
  termios.c_cc[VMIN] = 0;
  termios.c_cc[VTIME] = 0;
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void blockingReadMode()
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  /* [VMIN,VTIME] = [0,0] == polling read, 
   *              = [pos,0] == blocking read, 
   *              = [0,pos] == read with timeout, 
   *              = [pos,pos] == read with interbyte timeout
   */
  termios.c_cc[VMIN] = 1;
  termios.c_cc[VTIME] = 0;
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void TimeoutReadMode()
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  /* [VMIN,VTIME] = [0,0] == polling read, 
   *              = [pos,0] == blocking read, 
   *              = [0,pos] == read with timeout, 
   *              = [pos,pos] == read with interbyte timeout
   */
  termios.c_cc[VMIN] = 0;
  termios.c_cc[VTIME] = 1;
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void InterbyteTimeoutReadMode()
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  /* [VMIN,VTIME] = [0,0] == polling read, 
   *              = [pos,0] == blocking read, 
   *              = [0,pos] == read with timeout, 
   *              = [pos,pos] == read with interbyte timeout
   */
  termios.c_cc[VMIN] = 1;
  termios.c_cc[VTIME] = 1;
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

int isPollingReadMode()
{
  struct termios termios = orig_termios;
  
  /* [VMIN,VTIME] = [0,0] == polling read, 
   *              = [pos,0] == blocking read, 
   *              = [0,pos] == read with timeout, 
   *              = [pos,pos] == read with interbyte timeout
   */
  if(termios.c_cc[VMIN] == 0 && termios.c_cc[VTIME] == 0)
    {
      return 1;
    }
  else
    {
      return 0;
    }
}

int isBlockingReadMode()
{
  struct termios termios = orig_termios;
  
  /* [VMIN,VTIME] = [0,0] == polling read, 
   *              = [pos,0] == blocking read, 
   *              = [0,pos] == read with timeout, 
   *              = [pos,pos] == read with interbyte timeout
   */
  if(termios.c_cc[VMIN] > 0 && termios.c_cc[VTIME] == 0)
    {
      return 1;
    }
  else
    {
      return 0;
    }
}

int isTimeoutReadMode()
{
  struct termios termios = orig_termios;
  
  /* [VMIN,VTIME] = [0,0] == polling read, 
   *              = [pos,0] == blocking read, 
   *              = [0,pos] == read with timeout, 
   *              = [pos,pos] == read with interbyte timeout
   */
  if(termios.c_cc[VMIN] == 0 && termios.c_cc[VTIME] > 0)
    {
      return 1;
    }
  else
    {
      return 0;
    }
}

int isInterbyteTimeoutReadMode()
{
  struct termios termios = orig_termios;
  
  /* [VMIN,VTIME] = [0,0] == polling read, 
   *              = [pos,0] == blocking read, 
   *              = [0,pos] == read with timeout, 
   *              = [pos,pos] == read with interbyte timeout
   */
  if(termios.c_cc[VMIN] > 0 && termios.c_cc[VTIME] > 0)
    {
      return 1;
    }
  else
    {
      return 0;
    }
}

int main()
{
  disableCanonicalMode();
  disableEchoMode();
  do
    {
      int c = '\0';

      pollingReadMode();
      //blockingReadMode();
      //readWithTimeoutMode();
      //readWithInterbyteTimeoutMode();
      if(isPollingReadMode())
	printf("yes we are in polling read mode!\r");
      
      read(STDIN_FILENO, &c, 1);
      //c = getchar_unlocked();

      blockingReadMode();
      //if(isBlockingReadMode())
      //printf("yes we are in blocking read mode!\r");
      printf("%d\r", c);

      if ( c == CTRL_KEY('D') ) break;

    } while(1);
  printf("\n");
  
  enableCanonicalMode();
  enableEchoMode();
  setRawMode();
  setCanonicalMode();
  return 0;
}
