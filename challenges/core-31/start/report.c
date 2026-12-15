#include <stdio.h>

struct row { const char *name; int *cells; };

int row_sum(struct row *r, int n) {
    int s = 0;
    for (int i = 0; i < n; i++)
        s += r->cells[i];
    return s;
}

int main(void) {
    int a[3] = {1, 2, 3}, b[3] = {4, 5, 6}, c[3] = {7, 8, 9};
    struct row sales = {"sales", a}, costs = {"costs", b}, tax = {"tax", c};
    struct row refunds = {"refunds", NULL};
    int total = 0;
    total += row_sum(&sales, 3);
    total += row_sum(&costs, 3);
    total += row_sum(&tax, 3);
    printf("%d\n", total);
    total -= row_sum(&sales, 2);
    total -= row_sum(&costs, 2);
    total -= row_sum(&refunds, 2);
    printf("%d\n", total);
    return 0;
}
