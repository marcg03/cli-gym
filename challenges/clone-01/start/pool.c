#define _GNU_SOURCE
#include <pthread.h>
#include <unistd.h>

static void *work(void *name) {
    pthread_setname_np(pthread_self(), name);
    pause();
    return 0;
}

int main(void) {
    const char *names[] = { "reader", "flusher", "ticker", "sender" };
    pthread_t t;
    for (int i = 0; i < 4; i++)
        pthread_create(&t, 0, work, (void *)names[i]);
    pause();
}
