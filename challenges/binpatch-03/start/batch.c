#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    int n = argc > 1 ? atoi(argv[1]) : 1;
    if (n > 10) {
        fprintf(stderr, "too many items: %d\n", n);
        return 1;
    }
    printf("processing %d items\n", n);
    return 0;
}
