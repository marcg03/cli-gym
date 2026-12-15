gcc -g -O0 -o jobs jobs.c && rm jobs.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./jobs >/dev/null 2>&1
