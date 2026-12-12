#include <stdio.h>
#include <geo.h>
int main(void) {
#ifndef GEO_STATIC
  puts("built without geo's flags");
#endif
  printf("%d\n", geo_area(6, 7));
  return 0;
}
