gcc -g -O0 -o label label.c && rm label.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./label >/dev/null 2>&1
