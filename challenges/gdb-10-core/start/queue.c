#include <stdio.h>

int pending;

void flush(int n) {
    printf("flushing %d\n", n);
}

int main(void) {
    for (int i = 1; i <= 20; i++) {
        pending = pending * 3 % 1009 + i;
        if (i == 14)
            flush(pending);
    }
    return 0;
}
