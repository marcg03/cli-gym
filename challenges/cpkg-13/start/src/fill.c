#include <stdlib.h>
#include <stdio.h>
int main(void) {
  int *a = malloc(4 * sizeof *a);
  for (int i = 0; i <= 4; i++) a[i] = i;
  printf("%d\n", a[2]);
  free(a);
  return 0;
}
