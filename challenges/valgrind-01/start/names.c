#include <stdlib.h>
#include <string.h>

char *copy(const char *s) {
    char *p = malloc(strlen(s) + 1);
    strcpy(p, s);
    return p;
}

int main(void) {
    const char *names[] = {"alpha", "bravo", "charlie", "delta", "echo"};
    for (int i = 0; i < 5; i++)
        if (i % 2 == 0)
            copy(names[i]);
    return 0;
}
