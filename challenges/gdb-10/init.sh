gcc -g -O0 -o queue queue.c
gdb -q -batch -ex 'break flush' -ex run -ex 'generate-core-file core.dump' ./queue >/dev/null 2>&1
