#include <stdio.h>

unsigned mix(unsigned x, int i) {
    return x * 2654435761u + i;
}

int main(void) {
    unsigned h = 17;
    for (int i = 0; i < 1000; i++)
        h = mix(h, i);
    printf("%u\n", h);
    return 0;
}
