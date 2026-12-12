pkill -x ticker 2>/dev/null || true
cat > /tmp/ticker.c <<'C'
#include <unistd.h>

volatile long ticks;

int main(void) {
    for (;;) {
        ticks++;
        usleep(100000);
    }
}
C
gcc -g -O0 -o /tmp/ticker /tmp/ticker.c
cd /tmp && nohup ./ticker >/dev/null 2>&1 < /dev/null &
sleep 0.3
