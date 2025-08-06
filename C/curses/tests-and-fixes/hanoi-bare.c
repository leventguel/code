#include <stddef.h>
#include <stdio.h>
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

ppeg peg1, peg2, peg3;


void init_pegs(int);
void free_pegs();

int store_n_discs;

int main(int argc, char *argv[])
{
  //peg my_pegs[3]; /* an automatic array of size 3, of structs of type peg, with indices [0]-[2] */
  /* i.e. the array allocation is on the stack */

  /* Under the C standard, a structure with a flexible array can’t be part of another structure, and can’t be an element of an array. */

  /* With the pointer implementation, adding an array element requires an extra load initializing the structure on the heap. 
   * Each element added to the array requires two allocations for the object and its data member. The process results in 
   * fragmented memory between the object and the area pointed at by 'sizes'
   */
  
  int n_discs = 4; /* this has automatic storage and functions outside of main get it passed in
		* so at the time of function calls it's visible to them all 
		* it has to be initialized before getting passed on to the functions */

  //scanf("%d", &n_discs); /* initialize n_discs with user input */
  store_n_discs = n_discs;

  /* since structs with FAMs can't be part of another struct or array */
  peg1 = malloc(sizeof(struct _peg_struct));
  peg2 = malloc(sizeof(struct _peg_struct));
  peg3 = malloc(sizeof(struct _peg_struct));

  ppeg my_pegs[3]={peg1, peg2, peg3};
  
  init_pegs(n_discs);

  if(peg1 && peg2 && peg3)
    free_pegs();

  return 0;
}

/* we have to rewrite this in order to init pegs one by one */
/* since we don't have an array anymore */

void init_pegs(int n_discs)
{
  int size, temp, i;

  peg1->n_discs = n_discs; /* the source peg has n_disc discs at start */
	
  /* Allocate memory for size array 		
   * the number of discs on a peg can be at most n_discs
   */
  peg1->sizes = calloc(n_discs, sizeof(int));
  peg2->sizes = calloc(n_discs, sizeof(int));
  peg3->sizes = calloc(n_discs, sizeof(int));
  
  size = 3;
  for(i = 0; i < n_discs; ++i, size += 2) /* size increment for discs is 2 */
    {
      peg1->sizes[i] = size;
      peg2->sizes[i] = size;
      peg3->sizes[i] = size;
    }

  temp = (peg1->sizes[n_discs - 1] / 2); /* halving sizes of discs when more are added */
  peg1->bottomx = POSX + 1 + temp; /* screen positions */
  peg1->bottomy = POSY + 2 + n_discs;
  
  peg2->bottomx = peg1->bottomx + 2 + 2 * temp;
  peg2->bottomy = POSY + 2 + n_discs;
  
  peg3->bottomx = peg2->bottomx + 2 + 2 * temp; 
  peg3->bottomy = POSY + 2 + n_discs;
  
}

void free_pegs(void)
{
      free(peg1->sizes);
      free(peg2->sizes);
      free(peg3->sizes);
}
