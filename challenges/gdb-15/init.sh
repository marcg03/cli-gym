pkill -x archivist 2>/dev/null || true
rm -f /root/done.txt /root/state.txt
mkdir -p /tmp/.gym
cat > /tmp/.gym/archivist.c <<'EOF'
#include <stdio.h>
#include <unistd.h>

long files_seen = 0, bytes_seen = 0;

void dump_state(void) {
    FILE *f = fopen("/root/state.txt", "w");
    fprintf(f, "files=%ld bytes=%ld\n", files_seen, bytes_seen);
    fclose(f);
}

int main(void) {
    for (;;) {
        files_seen++;
        bytes_seen += 4096;
        sleep(1);
    }
}
EOF
gcc -g -O0 -o /tmp/.gym/archivist /tmp/.gym/archivist.c
nohup /tmp/.gym/archivist >/dev/null 2>&1 < /dev/null &
sleep 0.3
