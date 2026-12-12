#include <stdlib.h>

int main(void) {
    int *a = malloc(8 * sizeof *a);
    for (int i = 0; i <= 8; i++)
        a[i] = i;
    free(a);
    return 0;
}
