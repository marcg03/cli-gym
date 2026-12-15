#include <stdio.h>

struct node { int v; struct node *next; };

int total(struct node *n) {
    int s = 0;
    while (n) {
        s += n->v * 3;
        n = n->next;
    }
    return s;
}

int count(struct node *n) {
    int c = 0;
    for (; n; n = n->next)
        c++;
    return c;
}

int main(void) {
    struct node c = {3, (struct node *)0x18}, b = {2, &c}, a = {1, &b};
    printf("%d\n", count(&a) > 0 ? total(&a) : 0);
    return 0;
}
