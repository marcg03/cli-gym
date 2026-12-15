#include <stdio.h>
#include <string.h>

void format_name(char *dst, const char *first, const char *last) {
    strcpy(dst, first);
    strcat(dst, " ");
    strcat(dst, last);
}

void greet_all(const char *names[][2], int n) {
    char line[24];
    for (int i = 0; i < n; i++) {
        format_name(line, names[i][0], names[i][1]);
        printf("hello %s\n", line);
    }
}

int main(void) {
    const char *names[][2] = {{"ann", "lee"}, {"bartholomew", "featherstonehaugh"}};
    greet_all(names, 2);
    return 0;
}
