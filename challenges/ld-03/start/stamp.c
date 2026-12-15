#include <stdio.h>
#include <time.h>

int main(void) {
    struct timespec ts;
    clock_gettime(CLOCK_REALTIME, &ts);
    char buf[16];
    strftime(buf, sizeof buf, "%Y-%m-%d", gmtime(&ts.tv_sec));
    puts(buf);
    return 0;
}
