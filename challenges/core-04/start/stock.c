#include <stdio.h>

struct item { char name[16]; int count; struct item *next; };

int restock(struct item *it) {
    int added = 0;
    while (it->count < 10) {
        it->count++;
        added++;
    }
    return added;
}

int main(void) {
    struct item bolts = {"bolts", 4, NULL}, nuts = {"nuts", 12, &bolts};
    restock(&nuts);
    restock(nuts.next);
    restock(nuts.next->next);
    return 0;
}
