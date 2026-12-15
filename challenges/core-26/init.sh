gcc -g -O0 -o parse parse.c && rm parse.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./parse >/dev/null 2>&1
