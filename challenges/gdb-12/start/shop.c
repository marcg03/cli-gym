#include <stdio.h>

int total;

void charge(int cents) {
    total += cents;
}

int main(void) {
    int x = 7;
    for (int i = 0; i < 8; i++) {
        x = (x * 37 + 11) % 500;
        charge(x);
    }
    printf("total %d\n", total);
    return 0;
}
