#include <stdio.h>

struct dir { const char *name; struct dir *parent; };

unsigned hash_name(const char *s) {
    unsigned h = 5381;
    while (*s)
        h = h * 33 + *s++;
    return h;
}

unsigned walk_up(struct dir *d) {
    char path[64];
    snprintf(path, sizeof path, "%s/", d->name);
    if (!d->parent)
        return hash_name(path);
    return hash_name(path) ^ walk_up(d->parent);
}

int main(void) {
    struct dir root = {"/", NULL}, home = {"home", &root}, docs = {"docs", &home};
    root.parent = &docs;
    printf("%u\n", walk_up(&docs));
    return 0;
}
