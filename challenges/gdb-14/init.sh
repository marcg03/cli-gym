pkill -x doorman 2>/dev/null || true
rm -f /root/done.txt /root/state.txt
mkdir -p /tmp/.gym
cat > /tmp/.gym/doorman.c <<'EOF'
#include <stdio.h>
#include <unistd.h>

int badge_valid(void) { return 0; }

int main(void) {
    while (!badge_valid())
        sleep(1);
    FILE *f = fopen("/root/done.txt", "w");
    fputs("door open\n", f);
    fclose(f);
    return 0;
}
EOF
gcc -g -O0 -o /tmp/.gym/doorman /tmp/.gym/doorman.c
nohup /tmp/.gym/doorman >/dev/null 2>&1 < /dev/null &
sleep 0.3
