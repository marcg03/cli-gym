gcc -g -O2 -o sums sums.c && rm sums.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./sums >/dev/null 2>&1
