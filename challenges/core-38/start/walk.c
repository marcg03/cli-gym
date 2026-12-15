#include <stdio.h>

struct node { int v; struct node *next; };

int total(struct node *n) {
    int s = 0;
    for (; n; n = n->next)
        s += n->v * 3;
    return s;
}

int main(void) {
    struct node c = {3, NULL}, b = {2, &c}, a = {1, &b};
    printf("%d\n", total(&a));
    return 0;
}
