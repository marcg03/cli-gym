gcc -O0 -fno-omit-frame-pointer -o scan scan.c && rm scan.c
strip scan
gdb -q -batch -ex run -ex 'generate-core-file core' ./scan >/dev/null 2>&1
