pkill -x guard 2>/dev/null || true
rm -f /root/done.txt /root/state.txt
mkdir -p /tmp/.gym
cat > /tmp/.gym/guard.c <<'EOF'
#include <stdio.h>
#include <unistd.h>

int token_ok(void) { return 0; }

int main(void) {
    for (;;) {
        if (token_ok()) {
            FILE *f = fopen("/root/done.txt", "w");
            fputs("unlocked\n", f);
            fclose(f);
            return 0;
        }
        sleep(1);
    }
}
EOF
gym-toolchain gcc -O0 -o /tmp/.gym/guard /tmp/.gym/guard.c
nohup /tmp/.gym/guard >/dev/null 2>&1 < /dev/null &
sleep 0.3
cp /tmp/.gym/guard /tmp/.gym/guard.orig
