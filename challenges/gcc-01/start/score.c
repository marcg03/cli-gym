#include <stdio.h>

int main(void) {
    int total = 0;
    for (int i = 1; i <= 12; i++)
        total += i * i % 7;
    printf("score %d\n", total);
    return 0;
}
