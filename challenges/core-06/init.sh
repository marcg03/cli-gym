gcc -g -O0 -o loader loader.c && rm loader.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./loader >/dev/null 2>&1
