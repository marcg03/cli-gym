#include <stdio.h>

#ifndef LEVEL
#define LEVEL 0
#endif

int main(void) {
    printf("level %d, limit %d\n", LEVEL, LEVEL * 250);
    return 0;
}
