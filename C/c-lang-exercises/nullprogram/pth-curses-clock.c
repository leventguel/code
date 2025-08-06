#include <stdio.h>
#include <ncurses.h>
#if USE_PTH
#include <pth.h>
#else
#include <unistd.h>
#include <pthread.h>
#endif

int clockx = 0, clocky = 0;

void *run_clock (void *v)
{
  while (1)
    {
      draw_clock ();
      sleep (1);
    }
  return v;
}

int main ()
{
  /* ncurses init */
  initscr ();
  noecho ();
  cbreak ();
  keypad (stdscr, TRUE);

#if USE_PTH
  halfdelay (1);
  pth_init ();
  pth_spawn (NULL, &run_clock, NULL);
#else
  pthread_t thread;
  pthread_create (&thread, NULL, &run_clock, NULL);
#endif

  int ch;
  while ((ch = getch ()) != 'q')
    {
#if USE_PTH
      pth_yield (NULL);
#endif
      switch (ch)
        {
        case ERR:
          continue;
        case 'h':
        case KEY_LEFT:
        /* more switch code here. */
        }
    }

#if USE_PTH
  pth_kill ();
#endif
  endwin ();
  return 0;
}
