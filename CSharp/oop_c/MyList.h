#ifndef MYLIST_H
#define MYLIST_H

#include <stdlib.h>

typedef struct
{
	int *data;
	size_t count;
} ListAdmin;


ListAdmin *InitialiseList();
void DestroyList(ListAdmin **);

size_t ListCount(ListAdmin *);

int ListAdd(ListAdmin *, int item);
int ListGet(ListAdmin *, size_t index, int *item);
int ListRemove(ListAdmin *, int item);
void ListClear(ListAdmin *);

#endif
