#include <stdio.h>

unsigned score(const char *w) {
    unsigned s = 0;
    for (; *w; w++)
        s = s * 31 + *w;
    return s % 9973;
}

int main(void) {
    printf("%s\n", score("gymnasium") > 5000 ? "high" : "low");
    return 0;
}
