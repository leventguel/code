#ifndef SAFE_FREE_H
#define SAFE_FREE_H

extern void saferFree(void**);
#define safeFree(p) saferFree((void**)&(p))

#endif /* SAFE_FREE_H */

