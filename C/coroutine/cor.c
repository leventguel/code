#include <stdio.h>
#include <setjmp.h>

#define COROUTINE_STACK_SIZE 1024

typedef struct
{
  jmp_buf buf;
  char stack[COROUTINE_STACK_SIZE];
} coroutine_t;

void
coroutine_init (coroutine_t *co)
{
  setjmp (co->buf);
}

void
coroutine_start (coroutine_t *co, void (*func) (void))
{
  if (!setjmp (co->buf))
    {
      void *stack_top = co->stack + COROUTINE_STACK_SIZE;
      asm volatile ("movl %0, %%esp"::"r" (stack_top));
      func ();
    }
}

void
coroutine_yield (coroutine_t *co)
{
  longjmp (co->buf, 1);
}

void
example_coroutine (void)
{
  int i;
  for (i = 0; i < 5; i++)
    {
      printf ("Hello from the coroutine!\n");
      coroutine_yield ();
    }
}

int
main (int argc, char **argv)
{
  coroutine_t co;
  coroutine_init (&co);
  coroutine_start (&co, example_coroutine);
  return 0;
}
