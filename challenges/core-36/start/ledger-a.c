#include <stdio.h>
#include <string.h>

struct account { char id[8]; long cents; struct account *parent; };

int is_root(struct account *a) { return a->parent == NULL; }
int same(struct account *a, struct account *b) { return strcmp(a->id, b->id) == 0; }
long balance(struct account *a) { return a->cents; }

long rollup(struct account *a) {
    long s = 0;
    for (; a; a = a->parent)
        s += a->cents;
    return s;
}

int depth(struct account *a) {
    int d = 0;
    while (a->parent) {
        a = a->parent;
        d++;
    }
    return d;
}

int main(void) {
    struct account root = {"root", 100, NULL}, ops = {"ops", 40, &root};
    struct account team = {"team", 5, (struct account *)0x20};
    printf("%ld %ld\n", balance(&ops), rollup(&ops));
    printf("%d\n", depth(&team));
    return 0;
}
