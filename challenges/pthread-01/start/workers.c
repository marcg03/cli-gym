#include <pthread.h>
#include <stdio.h>

static void *hello(void *arg) {
    printf("worker %ld done\n", (long)arg);
    return 0;
}

int main(void) {
    pthread_t t[4];
    for (long i = 0; i < 4; i++)
        pthread_create(&t[i], 0, hello, (void *)i);
    return 0;
}
