#include "list.h"
#include <alloc.h>
#define ARRAY_LIST_CLASS        LIST_CLASS \
/*  Index of current member */  int curr; \
/*  Total members in array */   int tot_members;

typedef struct array_list {
  ARRAY_LIST_CLASS
} ARRAY_LIST;

ARRAY_LIST *new_array_list();
destroy_array_list(ARRAY_LIST *);
