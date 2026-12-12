#include <stdio.h>

int limit = 100;

void grow(int *p) { *p += 1; }

void adjust(int *p) {
    if (*p > 3)
        limit = *p * 2;
}

void report(int n) { printf("%d %d\n", n, limit); }

int main(void) {
    int n = 0;
    for (int i = 0; i < 6; i++) {
        grow(&n);
        report(n);
        adjust(&n);
    }
    return 0;
}
