#include <stdio.h>

int main(void) {
    char path[64];
    const char *parts[] = {"etc", "orbit", "conf.d", "main"};
    snprintf(path, sizeof path, "/%s/%s/%s/%s.toml", parts[0], parts[1], parts[2], parts[3]);
    FILE *f = fopen(path, "r");
    if (!f) { fprintf(stderr, "no config\n"); return 1; }
    return 0;
}
