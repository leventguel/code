#include <stddef.h>
#include <syscall.h>

// returns negative value for error (for example, if error is EINVAL, then -EINVAL is returned)
static int my_write(int fd, const void *buf, size_t size)
{
    long result;
    __asm__ __volatile__(
        "syscall"
        : "=a"(result)
        : "0"(__NR_write), "D"(fd), "S"(buf), "d"(size)
        : "cc", "rcx", "r11", "memory");
    return result;
}

static void my_exit(int code)
{
    __asm__ __volatile__(
        "syscall"
        :
        : "a"(__NR_exit)
        : "cc", "rcx", "r11", "memory");
    __builtin_unreachable(); // syscall above never returns
}

void _start()
{
    char text[] = "Hello, world!\n";

    // for this example let's ignore result of write
    // but you should really handle it
    // 1 is stdout file handle
    my_write(1, text, sizeof(text) - 1);

    my_exit(0);
}
