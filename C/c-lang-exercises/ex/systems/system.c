#define _XOPEN_SOURCE
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

/*
* my_system - synchronously spawns and waits for the command
* "/bin/sh -c <cmd>".
*
* Returns -1 on error of any sort, or the exit code from the
* launched process. Does not block or ignore any signals.
*/

int
my_system (const char *cmd)
{
  int status;
  pid_t pid;
  pid = fork ();
  if (pid == -1)
    return -1;
  else if (pid == 0)
    {
      const char *argv[4];
      argv[0] = "sh";
      argv[1] = "-c";
      argv[2] = cmd;
      argv[3] = NULL;
      execv ("/bin/sh", argv);
      exit (-1);
    }
  if (waitpid (pid, &status, 0) == -1)
    return -1;
  else if (WIFEXITED (status))
    return WEXITSTATUS (status);
  return -1;
}
