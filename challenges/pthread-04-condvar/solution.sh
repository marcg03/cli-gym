cat > wait.c <<'EOF'
#include <pthread.h>
#include <stdio.h>
#include <unistd.h>

static pthread_mutex_t m = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t cv = PTHREAD_COND_INITIALIZER;
static int ready, value;

static void *producer(void *arg) {
    sleep(1);
    pthread_mutex_lock(&m);
    value = 42;
    ready = 1;
    pthread_cond_signal(&cv);
    pthread_mutex_unlock(&m);
    return 0;
}

int main(void) {
    pthread_t t;
    pthread_create(&t, 0, producer, 0);
    pthread_mutex_lock(&m);
    while (!ready) {
        pthread_cond_wait(&cv, &m);
    }
    printf("%d\n", value);
    pthread_mutex_unlock(&m);
    pthread_join(t, 0);
}
EOF
