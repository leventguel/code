#include <string.h>
#include <wchar.h>

void func(const char *mbs) {
  size_t len;
  mbstate_t state;
  /* Initialize state to the initial state by using a multibyte conversion function on the mbstate_t object 'state'
   * by setting it all to zeros.
   */
  
  memset(&state, 0, sizeof(state));
  len = mbrlen(mbs, strlen(mbs), &state);
}
