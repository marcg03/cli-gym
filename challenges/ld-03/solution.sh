cat > fake.c <<'EOF'
#include <time.h>

time_t time(time_t *t) {
    if (t)
        *t = 946684800;
    return 946684800;
}

int clock_gettime(clockid_t id, struct timespec *ts) {
    ts->tv_sec = 946684800;
    ts->tv_nsec = 0;
    return 0;
}
EOF
gcc -shared -fPIC -o fake.so fake.c
