#include "config.h"
#include <stdio.h>
int main(void) {
#ifdef LOUD
  puts("HELLO!");
#else
  puts("hello");
#endif
  return 0;
}
