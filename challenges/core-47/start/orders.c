#include <stdio.h>
#include <stdlib.h>
#include "orders.h"

long order_total(struct order *o) {
    long t = o->item->price * o->qty;
    if (t > o->cust->credit)
        return -1;
    return t;
}

int main(void) {
    struct customer ann = {7, "ann", 2, 5000};
    struct product lamp = {311, 4, 1299, "desk lamp"}, rug = {312, 1, 8900, "rug"};
    struct order os[3] = {{1, &ann, &lamp, 2}, {2, NULL, &rug, 1}, {3, &ann, &rug, 1}};
    for (int i = 0; i < 3; i++)
        printf("%d %ld\n", os[i].id, order_total(&os[i]));
    return 0;
}
