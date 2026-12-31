gcc -g -O0 -o stock stock.c
gdb -q -batch -ex 'break audit' -ex run -ex 'generate-core-file core.dump' ./stock >/dev/null 2>&1
