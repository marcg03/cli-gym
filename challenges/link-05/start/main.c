#include <stdio.h>

extern float level;

int main(void) {
    float speed = level * 1.5f;
    printf("speed %g\n", speed);
    return 0;
}
