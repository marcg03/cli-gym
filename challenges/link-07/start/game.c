#include <stdio.h>

extern float time;

void update(void) {
    time += 1.5f;
    printf("played %g s\n", time);
}
