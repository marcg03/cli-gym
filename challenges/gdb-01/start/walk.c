#include <stdio.h>

struct node { int v; struct node *next; };

int count_up(struct node *n) {
    int s = 0;
    for (;;) {
        s += n->v;
        n = n->next;
    }
    return s;
}

int sum_list(struct node *n) { return count_up(n); }

int main(void) {
    struct node c = {3, 0}, b = {2, &c}, a = {1, &b};
    printf("%d\n", sum_list(&a));
    return 0;
}
