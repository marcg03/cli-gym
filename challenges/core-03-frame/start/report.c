#include <stdio.h>
#include <stdlib.h>

struct row { char name[8]; int amount; };

int format_row(struct row *r) { return printf("%-8s %6d\n", r->name, r->amount); }

int print_report(struct row **rows, int n) {
    int printed = 0;
    for (int i = 0; i < n; i++) {
        format_row(rows[i]);
        printed++;
    }
    return printed;
}

int main(void) {
    struct row *rows[60];
    for (int i = 0; i < 60; i++) {
        rows[i] = malloc(sizeof *rows[i]);
        snprintf(rows[i]->name, 8, "item%d", i);
        rows[i]->amount = i * 13 % 47;
    }
    free(rows[37]);
    rows[37] = NULL;
    print_report(rows, 60);
    return 0;
}
