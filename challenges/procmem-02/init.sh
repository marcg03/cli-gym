pkill -x meter 2>/dev/null || true
rm -f /root/done.txt /root/state.txt
mkdir -p /tmp/.gym
cat > /tmp/.gym/meter.c <<'EOF'
#include <stdio.h>
#include <unistd.h>

long calibration;
volatile int ready;

int main(void) {
    calibration = (getpid() * 7919L) % 100000 + 100000;
    while (!ready)
        sleep(1);
    FILE *f = fopen("/root/done.txt", "w");
    fprintf(f, "calibrated %ld\n", calibration);
    fclose(f);
    return 0;
}
EOF
gym-toolchain gcc -O0 -o /tmp/.gym/meter /tmp/.gym/meter.c
nohup /tmp/.gym/meter >/dev/null 2>&1 < /dev/null &
sleep 0.3
