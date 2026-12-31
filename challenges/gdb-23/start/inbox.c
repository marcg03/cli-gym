#include <stdlib.h>

struct msg { int id; struct msg *next; };

struct msg *inbox;

void poll_once(int tick) { (void)tick; }

int main(void) {
    unsigned x = 9;
    for (int tick = 0; tick < 500; tick++) {
        x = x * 1103515245u + 12345u;
        if ((x >> 16) % 100 < 52) {
            struct msg *m = malloc(sizeof *m);
            m->id = tick;
            m->next = inbox;
            inbox = m;
        } else if (inbox) {
            inbox = inbox->next;
        }
        poll_once(tick);
    }
    return 0;
}
