#include <stdio.h>

struct node { int v; struct node *next; };

int weigh(struct node *n) { return n->v * 3; }

int total(struct node *n) {
    int s = 0;
    for (; n; n = n->next->next)
        s += weigh(n);
    return s;
}

int main(void) {
    struct node c = {3, 0}, b = {2, &c}, a = {1, &b};
    printf("%d\n", total(&a));
    return 0;
}
