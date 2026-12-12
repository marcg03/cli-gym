gcc -g -O0 -o deep deep.c
ulimit -s 256
gdb -q -batch -ex run -ex 'generate-core-file core' ./deep >/dev/null 2>&1
