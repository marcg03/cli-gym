#include <stdio.h>

struct report { int id; const char *text; };

static struct report reports[] = {
    {1, "#0  0x0000000000401b52 in flush_cache (c=0x0) at cache.c:41"},
    {2, "#0  0x00000000004017e0 in free_page (p=0x10) at page.c:88"},
    {3, "#0  drop_lock () at lock.c:17"},
};

int word_count(const char *text) {
    int n = 0;
    for (; *text; text++)
        n += *text == ' ';
    return n + 1;
}

int main(void) {
    for (int i = 0; i < 3; i++) {
        puts(reports[i].text);
        printf("report #%d: %d words\n", reports[i].id, word_count(reports[i].text));
    }
    fflush(stdout);
    printf("%d\n", word_count(NULL));
    return 0;
}
