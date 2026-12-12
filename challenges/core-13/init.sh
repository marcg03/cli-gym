gcc -g -O0 -Wl,--build-id -o walk.full walk.c
objcopy --only-keep-debug walk.full walk.debug
strip -o walk walk.full
rm walk.c walk.full
gdb -q -batch -ex run -ex 'generate-core-file core' ./walk >/dev/null 2>&1
