#include <stddef.h>
#include <curses.h>
#include <stdlib.h>
#include <string.h>

#define POSX 10
#define POSY 10
#define DISC_CHAR '*'
#define PEG_CHAR '#'
#define TIME_OUT 300

typedef struct _peg_struct {
  int n_discs;		/* Number of discs at present 	*/
  int bottomx, bottomy;	/* bottom x, bottom y co-ord  	*/
  int *sizes;	        /* The disc sizes array		*/ /* this one is actually a pointer and has no size info with it */
}peg, *ppeg;

void init_pegs(ppeg, int);
void show_pegs(WINDOW *, ppeg, int);
void free_pegs(ppeg);
void solve_hanoi(ppeg, int, int, int, int);
void move_disc(ppeg, int, int, int);
void print_in_middle(int, int, int, char *, WINDOW *);
void check_usr_response(ppeg);

//ppeg peg1, peg2, peg3;

int store_n_discs;
char *welcome_string = "Enter the number of discs you want to be solved: ";

int main(void)
{
  int n_discs;
  peg my_pegs[3];
  //peg my_pegs[3]; /* an automatic array of size 3, of structs of type peg, with indices [0]-[2] */
  /* i.e. the array allocation is on the stack */

  /* Under the C standard, a structure with a flexible array can’t be part of another structure, and can’t be an element of an array. */

  /* With the pointer implementation, adding an array element requires an extra load initializing the structure on the heap. 
   * Each element added to the array requires two allocations for the object and its data member. The process results in 
   * fragmented memory between the object and the area pointed at by 'sizes'
   */
  
  /* this has automatic storage and functions outside of main get it passed in
   * so at the time of function calls it's visible to them all 
   * it has to be initialized before getting passed on to the functions */

  //scanf("%d", &n_discs); /* initialize n_discs with user input */

  initscr();	/* Start curses mode 		*/
  cbreak();	/* Line buffering disabled. Pass on every thing */
  keypad(stdscr, 1);
  curs_set(FALSE);
	
  print_in_middle(0, LINES / 2, COLS, welcome_string, NULL);
  scanw("%d", &n_discs); /* initialize n_discs with user input */
  store_n_discs = n_discs;

  timeout(TIME_OUT);
  noecho();
  
  /* pre allocate */
  //peg1 = malloc(sizeof(struct _peg_struct));
  //peg2 = malloc(sizeof(struct _peg_struct));
  //peg3 = malloc(sizeof(struct _peg_struct));
  
  init_pegs(my_pegs, n_discs);
  show_pegs(stdscr, my_pegs, n_discs);
  solve_hanoi(my_pegs, n_discs, 0, 1, 2);

  free_pegs(my_pegs);

  endwin();
  return EXIT_SUCCESS;
}

/* we have to rewrite this in order to init pegs one by one */
/* since we don't have an array anymore */

void solve_hanoi(ppeg my_pegs, int n_discs, int src, int aux, int dst) /* recursive function */
{
  if(n_discs == 0)
    return;
  /* recurrence relation for Towers of Hanoi is T[n] <= (2T[n]-1) + 1, with closed formula T[n] = 2^n-1 */
  solve_hanoi(my_pegs, n_discs - 1, src, dst, aux); /* T[n-1], i.e n-1 moves for transferring the smallest discs */
    
  move_disc(my_pegs, store_n_discs, src, dst); /* 1 move for transferring the largest disc */
  
  show_pegs(stdscr, my_pegs, store_n_discs); /* these two steps should actually not be part of the solver */
  
  check_usr_response(my_pegs); /* but moving them outside the recursion would require an extra loop */
  
  solve_hanoi(my_pegs, n_discs - 1, aux, src, dst); /* T[n-1], i.e. n-1 moves for transferring the smallest discs back onto the larger one */
}

void check_usr_response(ppeg my_pegs)
{
  int ch;

  ch = getch(); /* Waits for TIME_OUT milliseconds */
  if(ch == ERR)
    return;
  else	
    if(ch == KEY_F(1))
      {	free_pegs(my_pegs);
	endwin();
	exit(0);
      }
}

void move_disc(ppeg my_pegs, int n_discs, int src, int dst)
{
  int temp, index;

  --my_pegs[src].n_discs; /* decrease the disc count on the first source peg */
  index = 0; /* point at the first disc */
  while(my_pegs[src].sizes[index] == 0 && index != n_discs) /* sizes is treated like an array */
    ++index; /* move the pointer to the next bigger disc on the source peg */
  temp = my_pegs[src].sizes[index]; /* assign that one as a temporary */
  my_pegs[src].sizes[index] = 0; /* assign next disc on first peg as first disc for next round */
  
  index = 0; /* point at the first disc on the destination peg */
  while(my_pegs[dst].sizes[index] == 0 && index != n_discs)
    ++index; /* point at the next bigger disc position on destination peg */
  --index; /* decrease index since one disc was already moved to destination (reverse order!) */
  my_pegs[dst].sizes[index] = temp; /* assign that one as temporary */
  ++my_pegs[dst].n_discs; /* increase the disc count on the destination peg */
}	

void init_pegs(ppeg my_pegs, int n_discs)
{
  int size, temp, i;

  my_pegs[0].n_discs = n_discs;
	
  /* Allocate memory for size array 		
   * atmost the number of discs on a peg can be n_discs
   */
  for(i = 0; i < 3; ++i)
    my_pegs[i].sizes = calloc( n_discs, offsetof(struct _peg_struct, sizes) + sizeof(my_pegs->sizes[0]) );
  
  if(!my_pegs[i].sizes)
    {
    fprintf(stderr, "something wen't wrong, couldn't reserve memory for sizes!\n");
    exit(EXIT_FAILURE);
    }
  else
    {
      size = 3;
      for(i = 0; i < n_discs; ++i, size += 2)
	my_pegs[0].sizes[i] = size;
      
      temp = (my_pegs[0].sizes[n_discs -1 ] / 2);
      my_pegs[0].bottomx = POSX + 1 + temp;
      my_pegs[0].bottomy = POSY + 2 + n_discs;
      
      my_pegs[1].bottomx = my_pegs[0].bottomx + 2 + 2 * temp;
      my_pegs[1].bottomy = POSY + 2 + n_discs;
      
      my_pegs[2].bottomx = my_pegs[1].bottomx + 2 + 2 * temp; 
      my_pegs[2].bottomy = POSY + 2 + n_discs;
    }
}

void show_pegs(WINDOW *win, ppeg my_pegs, int n_discs)
{
  int i, j, k, x, y, size;
	
  wclear(win);
  attron(A_REVERSE);
  mvprintw(24, 0, "Press F1 to Exit");
  attroff(A_REVERSE);
  
  for(i = 0;i < 3; ++i)
    mvwprintw(win, my_pegs[i].bottomy - n_discs - 1, 
	      my_pegs[i].bottomx, "%c", PEG_CHAR);
  y = my_pegs[0].bottomy - n_discs;
  for(i = 0; i < 3; ++i)	/* For each peg */
    {	for(j = 0; j < n_discs; ++ j)	/* For each row */
	{	if(my_pegs[i].sizes[j] != 0)
	    {	size = my_pegs[i].sizes[j];
	      x = my_pegs[i].bottomx - (size / 2);
	      for(k = 0; k < size; ++k)
		mvwprintw(win, y, x + k, "%c", DISC_CHAR);
	    }
	  else	
	    mvwprintw(win, y, my_pegs[i].bottomx, "%c", PEG_CHAR);
	  ++y;
	}
      y = my_pegs[0].bottomy - n_discs;	
    }
  
  wrefresh(win);
}


void free_pegs(ppeg my_pegs)
{
      free(my_pegs[0].sizes);
      free(my_pegs[1].sizes);
      free(my_pegs[2].sizes);
}

/* -------------------------------------------------------------*
 * startx = 0 means at present x 				*
 * starty = 0 means at present y				*
 * win = NULL means take stdscr 				*
 * -------------------------------------------------------------*/

void print_in_middle(int startx, int starty, int width, char *string, WINDOW *win)
{
  int length, x, y;
  float temp;

  if(win == NULL)
    win = stdscr;
  getyx(win, y, x);
  if(startx != 0)
    x = startx;
  if(starty != 0)
    y = starty;
  if(width == 0)
    width = 80;

  length = (int)strlen(string);
  temp = (float)(width - length)/ 2;
  x = startx + (int)temp;
  mvwprintw(win, y, x, "%s", string);
  refresh();
}
