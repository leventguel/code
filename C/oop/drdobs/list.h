/* -------------------- List.H------------------ */
#include <stdio.h>
#include <stdlib.h>

#define LIST_CLASS unsigned (*at_top)(struct list*), \
           (*at_end)(struct list*), \
           (*is_empty)(struct list*), \
           (*find)(struct list *, ...); \
   void      (*prev)(struct list*), \
           (*next)(struct list *), \
           (*top)(struct list *), \
           (*seek)(struct list *, long, int), \
           (*end)(struct list *), \
           (*display)(struct list*), \
           (*add_member)(struct list*, void *), \
           (*replace_member)(struct list *, void *), \
   void      *(*current)(struct list *); \
   long      (*total_members)(struct list *), \
           (*tell)(struct list *);

typedef struct list {
   LIST_CLASS
} LIST;

LIST *new_list();
destroy_list(LIST *);

#define TRUE 1
#define FALSE 0
