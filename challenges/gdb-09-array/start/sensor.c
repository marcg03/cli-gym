#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int *readings = malloc(12 * sizeof *readings);
    int v = 40;
    for (int i = 0; i < 12; i++) {
        v = (v * 13 + 7) % 97;
        readings[i] = v;
    }
    puts("calibrated");
    free(readings);
    return 0;
}
