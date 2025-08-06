#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <termios.h>
#include <unistd.h>

#define CTRL_KEY(k) ((k) & 0x1f)

struct termios orig_termios;

void getOrigMode(void)
{
  tcgetattr(STDIN_FILENO, &orig_termios);
  tcgetattr(STDOUT_FILENO, &orig_termios);
  tcgetattr(STDERR_FILENO, &orig_termios);
}

void restoreOrigMode(void)
{
  getOrigMode();
  tcsetattr(STDIN_FILENO, TCSANOW, &orig_termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &orig_termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &orig_termios);
}

void setRawMode(void)
{
  struct termios termios = orig_termios;
  
  termios.c_iflag |= ~(BRKINT|ISTRIP|INLCR|ICRNL|IXON);
  termios.c_oflag |= ~OPOST;
  termios.c_lflag |= ~(ECHO|ICANON|ISIG|IEXTEN);
  termios.c_cflag |= ~(CSIZE|PARENB);
  termios.c_cflag |= ~(CS8);
  termios.c_cc[VMIN] = 0;
  termios.c_cc[VTIME] = 1;
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void setCanonicalMode(void)
{
  struct termios termios = orig_termios;
  
  termios.c_iflag |= (BRKINT|ISTRIP|INLCR|ICRNL|IXON);
  termios.c_oflag |= OPOST;
  termios.c_lflag |= (ECHO|ICANON|ISIG|IEXTEN);
  termios.c_cflag |= (CSIZE|PARENB);
  termios.c_cflag |= (CS8);
  termios.c_cc[VMIN] = 0;
  termios.c_cc[VTIME] = 1;
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void resetTerminal(void)
{
  struct termios termios = orig_termios;

  cfsetispeed(&termios, B38400);
  cfsetospeed(&termios, B38400);
  cfsetspeed(&termios, B38400);
  
  termios.c_iflag |= (BRKINT|IGNPAR|ICRNL|IXON|IMAXBEL|IUTF8);
  termios.c_iflag |= ~(IGNBRK|PARMRK|INPCK|ISTRIP|INLCR|IGNCR|IXOFF|IUCLC|IXANY);

  termios.c_oflag |= (OPOST|ONLCR);
  termios.c_oflag |= ((NLDLY&NL0&(~NL1))|(CRDLY&CR0)|(TABDLY&TAB0)|(BSDLY&BS0)|(VTDLY&VT0)|(FFDLY&FF0));
  termios.c_oflag |= ~(OLCUC|OCRNL|ONOCR|ONLRET|OFILL|OFDEL);
  
  termios.c_lflag |= (ISIG|ICANON|IEXTEN|ECHO|ECHOE|ECHOK|ECHOCTL|ECHOKE);
  termios.c_lflag |= ~(ECHONL|NOFLSH|XCASE|TOSTOP|ECHOPRT|FLUSHO|EXTPROC);

  termios.c_cflag |= (CS8|CREAD);
  termios.c_cflag |= ~(PARENB|PARODD|CMSPAR|HUPCL|CSTOPB|CLOCAL|CRTSCTS);

  termios.c_cc[VINTR] = 003;
  termios.c_cc[VQUIT] = 034;
  termios.c_cc[VERASE] = 0177;
  termios.c_cc[VKILL] = 025;
  termios.c_cc[VEOF] = 004;
  termios.c_cc[VSTART] = 021;
  termios.c_cc[VSTOP] = 023;
  termios.c_cc[VSUSP] = 032;
  termios.c_cc[VREPRINT] = 022;
  termios.c_cc[VWERASE] = 027;
  termios.c_cc[VLNEXT] = 026;
  termios.c_cc[VDISCARD] = 017;
  
  termios.c_cc[VMIN] = 0;
  termios.c_cc[VTIME] = 1;
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void disableCanonicalMode(void)
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_lflag |= ~(ICANON);
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void enableCanonicalMode(void)
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_lflag |= (ICANON);

  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void disableEchoMode(void)
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_lflag |= ~(ECHO);
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void enableEchoMode(void)
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_lflag |= (ECHO);
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void enable8BitClean(void)
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_lflag |= (CS8);
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void disable8BitClean(void)
{
  getOrigMode();
  atexit(restoreOrigMode);
  
  struct termios termios = orig_termios;
  
  termios.c_lflag |= ~(CS8);
  
  tcsetattr(STDIN_FILENO, TCSANOW, &termios);
  tcsetattr(STDOUT_FILENO, TCSANOW, &termios);
  tcsetattr(STDERR_FILENO, TCSANOW, &termios);
}

void pollingReadMode(void)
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

void blockingReadMode(void)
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

void TimeoutReadMode(void)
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

void InterbyteTimeoutReadMode(void)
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

int isPollingReadMode(void)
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

int isBlockingReadMode(void)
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

int isTimeoutReadMode(void)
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

int isInterbyteTimeoutReadMode(void)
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

int main(void)
{
  //setRawMode();
  resetTerminal();
  return EXIT_SUCCESS;
}
