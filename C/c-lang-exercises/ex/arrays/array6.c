#include <stdio.h>

#define i 5
#define j 6
//int i=5,j=6;

int
main ()
{
  int r = 0, c = 0;

  // int array[4][5];
  //char array[i][j] = {
  //      {0, 0, 0, 0, 0, 0},
  //      {0, 0, 0, 0, 0, 0},
  //      {0, 0, 0, 0, 0, 0},
  //      {0, 0, 0, 0, 0, 0},
  //      {0, 0, 0, 0, 0, 0}
  //};
  char array[i][j];
  //char array2[j][i]={
  //      {0,0,0,0,0},
  //      {0,0,0,0,0},
  //      {0,0,0,0,0},
  //      {0,0,0,0,0},
  //      {0,0,0,0,0},
  //      {0,0,0,0,0}};
  char array2[j][i];
  char arraysz = sizeof (array) / sizeof (array[0]);
  char rowsz = sizeof (array[0]);

  for (r = 0; r < 5; r++)
    for (c = 0; c < 6; c++)
      {
	array[r][c] = 0;
	printf ("%d ", array[r][c]);
      }

  char d = 0;
  int h = 0;
  char ca[27] = { };

  printf ("\n");
  for (d = 97; d <= 122; ++d, ++h)
    {
      printf ("%c ", ca[h] = d);
      //printf("%c ", ca[h++] = d);
    }
  printf ("\n");

  //for (h = 0; h < 27; h++) {
  //      ca[h]++;
  //}
  //Array
  char (*cptr) = NULL;		//character pointer
  char (*aptr)[j] = NULL;	//array column  pointer
  char (*bptr)[i] = NULL;	//array row pointer
  char *dataptr = NULL;		//character pointer
  aptr = array;
  cptr = ca;
  for (aptr = array; aptr < array + i; aptr++)	// 5 rows
    {				//make it point to the columns while processing the 5 rows a 6 elements
      dataptr = (char *) aptr + ((*(char *) aptr) * ((*(char *) aptr) + j));
      for (bptr = (char (*)[5]) array; bptr < (char (*)[5]) array + j; bptr++)
	{
	  *dataptr = *cptr++;
	  //printf("%d ", *dataptr);
	  r = *(char *) aptr;
	  c = *(char *) bptr;
	  array[r][c] = *dataptr++;
	  //cptr++;
	  //dataptr++;
	}
    }

  //printf("\n\nElements: \n");
  //for (r = 0; r < 5; r++) {
  //      for (c = 0; c < 6; c++) {
  //              printf("%c ", array[r][c]);
  //      } 
  //}

  //printf("\n\nColumns: \n");
  //for (c = 0; c < 6; c++) {
  //      for (r = 0; r < 5; r++) {
  //              printf("%c ", array[r][c]);
  //      } printf("\n");
  //}

  //printf("\nColumns explicit: \n");
  //printf("%c %c %c %c %c\n", array[0][0], array[1][0],array[2][0],array[3][0],array[4][0]);
  //printf("%c %c %c %c %c\n", array[0][1], array[1][1],array[2][1],array[3][1],array[4][1]);
  //printf("%c %c %c %c %c\n", array[0][2], array[1][2],array[2][2],array[3][2],array[4][2]);
  //printf("%c %c %c %c %c\n", array[0][3], array[1][3],array[2][3],array[3][3],array[4][3]);
  //printf("%c %c %c %c %c\n", array[0][4], array[1][4],array[2][4],array[3][4],array[4][4]);
  //printf("%c %c %c %c %c\n", array[0][5], array[1][5],array[2][5],array[3][5],array[4][5]);

  //printf("\nRows explicit: \n");
  //printf("%c %c %c %c %c %c\n", array[0][0], array[0][1],array[0][2],array[0][3],array[0][4],array[0][5]);
  //printf("%c %c %c %c %c %c\n", array[1][0], array[1][1],array[1][2],array[1][3],array[1][4],array[1][5]);
  //printf("%c %c %c %c %c %c\n", array[2][0], array[2][1],array[2][2],array[2][3],array[2][4],array[2][5]);
  //printf("%c %c %c %c %c %c\n", array[3][0], array[3][1],array[3][2],array[3][3],array[3][4],array[3][5]);
  //printf("%c %c %c %c %c %c\n", array[4][0], array[4][1],array[4][2],array[4][3],array[4][4],array[4][5]);

  printf ("\nRows Array: \n");
  for (r = 0; r < i; ++r)
    {
      for (c = 0; c < j; ++c)
	{
	  printf ("%c ", array[r][c]);
	}
      printf ("\n");
    }

  //Array2
  //dataptr=NULL;
  //char (*aptr2)[i]=NULL; // rows are 5 elems long
  //aptr2 = array2;
  //cptr = ca;
  //for (r=0; r<i; r++) {
  //      dataptr=(*aptr2+r*j);
  //      for(c=0; c<j; c++) {
  //              if( (*dataptr=(*cptr++))>0 ) {
  //                    array2[r][c]=*dataptr;
  //                      }
  //              dataptr++;
  //      }
  //}     

  printf ("\n\nRows Array2: \n");
  for (r = 0; r < j; r++)
    {
      for (c = 0; c < i; c++)
	{
	  array2[r][c] = array[c][r];
	  printf ("%c ", array2[r][c]);
	}
      printf ("\n");
    }

  printf ("\nsize of rows (i.e. columns in each row==subarrays) %d", rowsz);
  printf ("\nsize of array (i.e. amount of rows) %d \n", arraysz);
  return 0;
}
