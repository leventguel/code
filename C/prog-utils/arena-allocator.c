typedef struct {
  char *beg;
  char *end;
  void **jmp_buf;
} arena;

void *alloc(arena *a, ptrdiff_t size, ptrdiff_t align, ptrdiff_t count)
{
  ptrdiff_t padding = -(uintptr_t)a->beg & (align - 1);
  ptrdiff_t available = a->end - a->beg - padding;
  if (available < 0 || count > available/size) {
    // abort(); one possible out-of-memory policy
    // or this one
    if (/* out of memory */) {
        __builtin_longjmp(a->jmp_buf, 1);
    }
    // ...
  }
  void *p = a->beg + padding;
  a->beg += padding + count*size;
  return memset(p, 0, count*size);
}
