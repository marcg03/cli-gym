gcc -g -O0 -o scale scale.c && rm scale.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./scale >/dev/null 2>&1
