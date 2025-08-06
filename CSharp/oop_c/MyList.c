#include "MyList.h"

static const int MaxLength = 1000;

static void removeItemAt(ListAdmin *this, size_t index)
{
	for(size_t i = index + 1; i < this->count; i++)
	{
		this->data[i-1] = this->data[i];
	}
	this->count--;
}

ListAdmin *InitialiseList()
{
	ListAdmin *this = malloc(sizeof(*this));
	this->data = malloc(MaxLength * sizeof(*(this->data)));
	this->count = 0;
	return this;
}
void DestroyList(ListAdmin **thisptr)
{
	free((*thisptr)->data);
	(*thisptr)->data = NULL;
	free(*thisptr);
	*thisptr = NULL;
}

size_t ListCount(ListAdmin *this)
{
	return this->count;
}

int ListAdd(ListAdmin *this, int item)
{
	if (this->count >= (size_t) MaxLength)
	{
		return -1;
	}

	this->data[this->count++] = item;
	return 0;
}

int ListGet(ListAdmin *this, size_t index, int *item)
{
	if (index >= this->count)
	{
		return -1;
	}

	*item = this->data[index];
	return 0;
}

int ListRemove(ListAdmin *this, int item)
{
	for(size_t i = 0; i < this->count; i++)
	{
		if(this->data[i] == item)
		{
			removeItemAt(this, i);
			return 0;
		}
	}

	return -1;
}

void ListClear(ListAdmin *this)
{
	this->count = 0;
}