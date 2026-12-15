gcc -g -O0 -Wl,--build-id -o walk walk.c && rm walk.c
objcopy --only-keep-debug walk walk.debug
strip walk
