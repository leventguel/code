#include <stdio.h>
#include <math.h>
#include <limits.h>

#if defined(__MINGW32__) || defined(__MINGW64__)

/* Define CHARBITS and FLOATBITS for portability */
#define CHARBITS CHAR_BIT
#define FLOATBITS (sizeof(float) * CHAR_BIT)

#define GET_BIT(x, n) ((((const char *) &x)[0] >> ((n) % CHAR_BIT)) & 0x01)
#define PUT_BIT(x, n) (putchar(GET_BIT((x), (n)) ? '1' : '0'))

#else

#include <values.h>

/* Endianness testing */
const int EndianTest = 0x04030201;

#define LITTLE_ENDIAN() (*((const char *) &EndianTest) == 0x01)

/* Extract nth LSB from object stored in lvalue x */
#define GET_BIT(x, n) ((((const char *) &x)[LITTLE_ENDIAN() ? (n) / CHARBITS : sizeof(x) - (n) / CHARBITS - 1] >> ((n) % CHARBITS)) & 0x01)

#define PUT_BIT(x, n) (putchar(GET_BIT((x), (n)) ? '1' : '0'))

#endif

/* Function to print float's bit-level representation */
void print_float_bits(float f) {
    int i;

    // Print the sign bit (bit 31)
    PUT_BIT(f, 31);
    putchar(' ');

    // Print the exponent bits (bits 23-30)
    for (i = 30; i >= 23; i--) {
        PUT_BIT(f, i);
    }
    putchar(' ');

    // Print the mantissa bits (bits 0-22)
    for (i = 22; i >= 0; i--) {
        PUT_BIT(f, i);
    }
}

int main(int argc, char **argv) {
    float f;

    while (scanf("%f", &f) == 1) {
        printf("%10g = %24.17g = ", f, f);
        print_float_bits(f);
        putchar('\n');
    }

    return 0;
}
