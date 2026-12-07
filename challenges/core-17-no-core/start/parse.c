#include <stdio.h>
#include <string.h>

struct line { char *text; };

int field_count(struct line *l) {
    int n = 1;
    for (char *p = l->text; *p; p++)
        if (*p == ',')
            n++;
    return n;
}

int parse_line(struct line *l) { return field_count(l); }

int read_all(struct line *lines, int count) {
    int total = 0;
    for (int i = 0; i < count; i++)
        total += parse_line(&lines[i]);
    return total;
}

int main(void) {
    struct line lines[] = {{"a,b,c"}, {"d,e"}, {NULL}, {"f"}};
    printf("%d\n", read_all(lines, 4));
    return 0;
}
