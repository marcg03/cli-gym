#include <stdio.h>
#include <string.h>

void readline_of(const char *path, char *buf, int n) {
    FILE *f = fopen(path, "r");
    if (!f || !fgets(buf, n, f)) { buf[0] = 0; return; }
    buf[strcspn(buf, "\n")] = 0;
    fclose(f);
}

int main(void) {
    char a[64], b[64];
    readline_of("conf/net.conf", a, sizeof a);
    readline_of("conf/auth.conf", b, sizeof b);
    printf("%s %s\n", a, b);
    return 0;
}
