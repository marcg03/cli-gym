#include <assert.h>
#include <stdio.h>

int count_words(const char *s) {
    int n = 0, in = 0;
    for (; *s; s++) {
        if (*s == ' ') in = 0;
        else if (!in) { in = 1; n++; }
    }
    return n;
}

void check_index(int words) { assert(words < 5); }

int main(void) {
    int words = count_words("the quick brown fox jumps over");
    check_index(words);
    printf("%d words\n", words);
    return 0;
}
