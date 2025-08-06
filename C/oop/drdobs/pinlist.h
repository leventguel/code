/* ----------------- PINLIST.H-------------------- */
#include "sqlite3.h"
#include "list.h"

#define SQLITE_LIST_CLASS       LIST_CLASS \
/*  Sqlite Database Object */       sqlite3 db; \
/*Pinnacle Database Table */    DBTAB table; \
/*  Boolean flags*/    unsigned is_at_top, is_at_bottom;

typedef struct pinnacle_list {
   PINNACLE_LIST_CLASS
} PINNACLE_LIST;

PINNACLE_LIST *new_pinnacle_list(char *database,
char *table);
