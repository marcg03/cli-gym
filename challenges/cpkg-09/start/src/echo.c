#include <stdio.h>
int main(int argc, char **argv) {
  const char *msg = argc > 1 ? argv[1] : "hello";
  printf(msg);
  puts("");
  return 0;
}
