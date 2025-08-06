#include <assert.h>
#include <uchar.h>
#include <stdio.h>
#include <stdlib.h>
#include "UTF8String.h"

typedef struct UTF8String {
  size_t SizeInCodeUnits;
  char8_t *Data;
} UTF8String;

char8_t *UTF8String_GetCString(UTF8String String) {
  return String.Data;
}

UTF8String UTF8String_Init(const char8_t *CodeUnits) {
  UTF8String String = {};
  String.SizeInCodeUnits = strlen(CodeUnits);
  memcpy(String.Data, CodeUnits, String.SizeInCodeUnits);
  return String;
}

bool UTF8String_Append(UTF8String String, const char8_t *String2Append) {
  size_t AppendSize = strlen(String2Append);
  char8_t *Reallocated = realloc(String.Data, String.SizeInCodeUnits +
				 AppendSize);
  assert(Reallocated != NULL);
  for (size_t ReallocCodeUnit = 0; ReallocCodeUnit < String.SizeInCodeUnits
	 + AppendSize; ReallocCodeUnit++) {
    if (ReallocCodeUnit < String.SizeInCodeUnits) {
      Reallocated[ReallocCodeUnit] = String.Data[ReallocCodeUnit];
    } else if (ReallocCodeUnit < String.SizeInCodeUnits + AppendSize) {
      Reallocated[ReallocCodeUnit] = String2Append[ReallocCodeUnit +
						   AppendSize];
    }
  }
  String.SizeInCodeUnits += AppendSize;
  return true;
}

int main(int argc, const char *argv[]) {
  UTF8String String = u8"Hello, ";
  String += "World!";
  printf("%s\n", UTF8String_GetCString(String)); // Output’s “Hello, World! \n” (Without quotes)
  return 0;
}
