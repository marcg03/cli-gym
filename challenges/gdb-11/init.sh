pkill -x waiter 2>/dev/null; rm -f /root/done.txt
cat > /tmp/waiter.c <<'EOF'
#include <stdio.h>
#include <unistd.h>

volatile int ready;

int main(void) {
    while (!ready)
        sleep(1);
    FILE *f = fopen("/root/done.txt", "w");
    fputs("finished\n", f);
    fclose(f);
    return 0;
}
EOF
gcc -g -O0 -o /tmp/waiter /tmp/waiter.c
nohup /tmp/waiter >/dev/null 2>&1 < /dev/null &
sleep 0.3
