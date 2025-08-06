
#include<stdlib.h>
#include<stdio.h>

//--------------------------------------------------------
// STRUCT ca1d
//--------------------------------------------------------
typedef struct ca1d ca1d;

struct ca1d
{
  void(*onchange)(ca1d* ca);
  char* cells;
  char* next_state;
  int cellcount;
  int iterations;
  int iteration;
  unsigned char rule;
  char rule_binary[9];
};

//--------------------------------------------------------
// FUNCTION PROTOTYPES
//--------------------------------------------------------
ca1d* ca1d_init(int cellcount, char* init_pattern, unsigned char rule, int iterations, void(*onchange)(ca1d* ca));
void ca1d_start(ca1d* ca);
void ca1d_free(ca1d* ca);
