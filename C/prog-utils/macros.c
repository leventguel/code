#define assert(c)  while (!(c))  __builtin_trap() || __builtin_unreachable()

#define sizeof(x)    (ptrdiff_t)sizeof(x)
#define countof(a)    (size)(sizeof(a) / sizeof(*(a)))
#define lengthof(s)   (countof(s) - 1)

#define s8(s) (s8){(u8 *)s, lengthof(s)}
#define s16(s) (s16){u##s, lengthof(u##s)}

#ifdef DEBUG
#  if __GNUC__
#    define assert(c) if (!(c)) __builtin_trap() || __builtin_unreachable()
#  elif _MSC_VER
#    define assert(c) if (!(c)) __debugbreak()
#  else
#    define assert(c) if (!(c)) *(volatile int *)0 = 0
#  endif
#else
#  define assert(c)
#endif

#define new(...)            newx(__VA_ARGS__,new4,new3,new2)(__VA_ARGS__)
#define newx(a,b,c,d,e,...) e
#define new2(a, t)          (t *)alloc(a, sizeof(t), alignof(t), 1, 0)
#define new3(a, t, n)       (t *)alloc(a, sizeof(t), alignof(t), n, 0)
#define new4(a, t, n, f)    (t *)alloc(a, sizeof(t), alignof(t), n, f)

#define new(a, t, n)  (t *)alloc(a, sizeof(t), _Alignof(t), n)

#define ABS(x)    (((x) >= 0) ? (x) : -(unsigned long)(x))
