#include <stdbool.h>
#include <uchar.h>
#include <string.h>

#ifndef UTF8String_h
#define UTF8String_h

typedef struct UTF8String UTF8String;

UTF8String UTF8String_Init(const char8_t *CodeUnits);

_Operator = UTF8String_Init;

bool UTF8String_Append(UTF8String String, const char8_t *String2Append);

_Operator += UTF8String_Append;

#endif /* UTF8String_h */
