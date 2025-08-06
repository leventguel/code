/*
 * Print the ELF Program Header Table in an ELF object.
 */

#include <err.h>
#include <fcntl.h>

#include <gelf.h>
#include <stdio.h>
#include <stdlib.h>
#include <sysexits.h>
#include <unistd.h>
#include <bsd/vis.h>

void
print_ptype(size_t pt)
{
  char *s;

#define C(V) case PT_##V: s = #V; break
  switch(pt) {
    C(NULL); C(LOAD); C(DYNAMIC);
    C(INTERP); C(NOTE); C(SHLIB);
    C(PHDR); C(TLS); C(SUNW_UNWIND);
    C(SUNWBSS); C(SUNWSTACK); C(SUNWDTRACE);
    C(SUNWCAP);
  default:
    s="unknown";
    break;
  }
  (void) printf(" \"%s\"", s);
#undef C
}

