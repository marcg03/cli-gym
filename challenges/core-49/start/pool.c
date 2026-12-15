#include <pthread.h>
#include <stdio.h>
#include <unistd.h>

struct worker { int id; long done; long *limit; };

long step(struct worker *w) {
    w->done++;
    return w->done > 50000000 ? *w->limit : 0;
}

void *run(void *arg) {
    struct worker *w = arg;
    for (;;)
        step(w);
    return NULL;
}

int main(void) {
    static long cap = 1L << 40;
    struct worker ws[6];
    pthread_t t[6];
    pthread_attr_t attr;
    pthread_attr_init(&attr);
    pthread_attr_setguardsize(&attr, 0); /* see the answer */
    for (int i = 0; i < 6; i++) {
        ws[i] = (struct worker){i, 0, i == 4 ? NULL : &cap};
        pthread_create(&t[i], &attr, run, &ws[i]);
    }
    for (volatile long spins = 0;; spins++)
        ;
    return 0;
}
