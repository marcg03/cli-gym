gcc -g -O0 -pthread -o pool pool.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./pool >/dev/null 2>&1
