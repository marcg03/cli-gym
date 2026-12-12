gcc -g -O0 -o stock stock.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./stock >/dev/null 2>&1
