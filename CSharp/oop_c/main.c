#include "MyList.h"
#include <stdio.h>

int main(void)
{
	ListAdmin *list1 = InitialiseList();
	ListAdmin *list2 = InitialiseList();

	ListAdd(list1, 1);
	ListAdd(list1, 2);
	ListAdd(list1, 3);
	ListAdd(list1, 4);
	ListAdd(list1, 5);
	ListAdd(list1, 6);

	printf("List 2 is still empty: %lu items\n", ListCount(list2));

	for(size_t i = 0; i < ListCount(list1); i++)
	{
		int value;
		ListGet(list1, i, &value);
		printf("item %lu is: %d\n", i, value);
	}

	printf("removing from list 1: %d\n", ListRemove(list1, 4));
	for(size_t i = 0; i < ListCount(list1); i++)
	{
		int value;
		ListGet(list1, i, &value);
		printf("item %lu is: %d\n", i, value);
	}

	printf("removing from list 2: %d\n", ListRemove(list2, 4));

	return 0;	
}