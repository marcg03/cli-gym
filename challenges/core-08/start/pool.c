#include <pthread.h>
#include <stdio.h>
#include <unistd.h>

volatile long lines, ticks;

void *reader(void *arg) {
    for (;;)
        lines++;
    return NULL;
}

void *ticker(void *arg) {
    for (;;)
        ticks++;
    return NULL;
}

void *checker(void *arg) {
    int *limits = arg;
    usleep(200000);
    return (void *)(long)limits[3];
}

int main(void) {
    pthread_t t[3], extra[2];
    pthread_create(&t[0], NULL, reader, NULL);
    pthread_create(&t[1], NULL, ticker, NULL);
    pthread_create(&extra[0], NULL, ticker, NULL);
    pthread_create(&extra[1], NULL, reader, NULL);
    pthread_create(&t[2], NULL, checker, NULL);
    pthread_join(t[2], NULL);
    return 0;
}
