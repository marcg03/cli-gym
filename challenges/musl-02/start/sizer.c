#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    long n = strtol(argc > 1 ? argv[1] : "1", NULL, 10);
    printf("%ld\n", n * 2);
    return 0;
}
