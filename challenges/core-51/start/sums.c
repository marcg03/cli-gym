#include <stdio.h>
#include <stdlib.h>

__attribute__((noinline)) int checksum(const int *buf, int len) {
    int sum = 0;
    for (int i = 0; i < len; i++)
        sum = sum * 31 + buf[i];
    return sum;
}

int main(int argc, char **argv) {
    int len = argc > 1 ? atoi(argv[1]) : 4000000;
    int *buf = malloc(64 * sizeof *buf);
    for (int i = 0; i < 64; i++)
        buf[i] = i;
    printf("%d\n", checksum(buf, len));
    return 0;
}
