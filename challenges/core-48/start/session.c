#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct session { char *user; char *log; int open; };

void close_session(struct session *s) {
    free(s->log);
    s->open = 0;
}

void flush_log(struct session *s) {
    if (s->log)
        printf("log: %s\n", s->log);
    free(s->log);
    s->log = NULL;
}

int main(void) {
    struct session s = {strdup("ann"), strdup("login ok"), 1};
    close_session(&s);
    flush_log(&s);
    free(s.user);
    return 0;
}
