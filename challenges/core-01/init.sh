gcc -g -O0 -o calc calc.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./calc >/dev/null 2>&1
