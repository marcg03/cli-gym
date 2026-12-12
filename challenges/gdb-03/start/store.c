#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    int n = atoi(argv[1]);
    int *t = 0;
    if (argc > 2) t = malloc(4);
    t[0] = n;
    printf("%d\n", t[0]);
    return 0;
}
