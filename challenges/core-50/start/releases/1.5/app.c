#include <stdio.h>

/* 1.5: heaviest() now documented.
 * Returns the largest item, or 0 for an empty batch.
 * Items are never negative.
 */

struct batch { int n; int *items; };

int heaviest(struct batch *b) {
    int max = 0;
    for (int i = 0; i < b->n; i++)
        if (b->items[i] > max)
            max = b->items[i];
    return max;
}

int main(void) {
    int a[3] = {4, 9, 2};
    struct batch ok = {3, a}, broken = {3, NULL};
    printf("%d\n", heaviest(&ok));
    printf("%d\n", heaviest(&broken));
    return 0;
}
