#include <pthread.h>
#include <stdio.h>

static long counter;

static void *work(void *arg) {
    for (int i = 0; i < 1000000; i++)
        counter++;
    return 0;
}

int main(void) {
    pthread_t t[4];
    for (int i = 0; i < 4; i++) pthread_create(&t[i], 0, work, 0);
    for (int i = 0; i < 4; i++) pthread_join(t[i], 0);
    printf("%ld\n", counter);
}
