#include <stdio.h>
#include <string.h>

const char *tags[] = {"red", "green", NULL, "blue"};

int main(void) {
    size_t n = 0;
    for (int i = 0; i < 4; i++)
        n += strlen(tags[i]);
    printf("%zu\n", n);
    return 0;
}
