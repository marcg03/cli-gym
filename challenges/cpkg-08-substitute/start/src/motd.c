#include <stdio.h>
int main(void) {
  char line[256];
  FILE *f = fopen("/usr/share/motd/message.txt", "r");
  if (!f) { puts("cannot open /usr/share/motd/message.txt"); return 1; }
  if (fgets(line, sizeof line, f)) fputs(line, stdout);
  return 0;
}
