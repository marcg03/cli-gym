#include <stdio.h>
#include <string.h>

int parse(const char *s) {
    int n = 0;
    while (*s) {
        if (*s == ',')
            n++;
        s++;
    }
    return n;
}

int main(int argc, char **argv) {
    printf("%d\n", parse(argc > 1 ? argv[1] : "a,b,c"));
    return 0;
}
