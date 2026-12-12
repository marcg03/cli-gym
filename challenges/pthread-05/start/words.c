#include <pthread.h>
#include <stdio.h>
#include <string.h>

static void *count(void *arg) {
    char line[256];
    strcpy(line, arg);
    int n = 0;
    for (int round = 0; round < 20000; round++) {
        strcpy(line, arg);
        n = 0;
        for (char *w = strtok(line, " "); w; w = strtok(NULL, " "))
            n++;
    }
    printf("%d\n", n);
    return 0;
}

int main(void) {
    pthread_t a, b;
    pthread_create(&a, 0, count, "one two three four five six");
    pthread_create(&b, 0, count, "alpha beta gamma");
    pthread_join(a, 0);
    pthread_join(b, 0);
}
