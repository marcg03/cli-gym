#include <stdio.h>

extern float game_time;

void update(void) {
    game_time += 1.5f;
    printf("played %g s\n", game_time);
}
