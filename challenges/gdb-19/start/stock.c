#include <stdio.h>
#include <stdlib.h>

struct item { char *name; int qty; struct item *next; };

struct item *head;

void audit(void) {}

int main(void) {
    static const char *kind[] = {"bolt", "nut", "washer", "screw", "hinge", "clamp", "bracket"};
    unsigned x = 5;
    for (int i = 0; i < 400; i++) {
        struct item *it = malloc(sizeof *it);
        x = x * 1103515245u + 12345u;
        it->name = malloc(16);
        snprintf(it->name, 16, "%s-%d", kind[(x >> 16) % 7], i);
        it->qty = (x >> 20) % 40;
        it->next = head;
        head = it;
    }
    audit();
    return 0;
}
