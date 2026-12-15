gym-toolchain gcc -g -O0 -Wl,--build-id -o walk walk.c && rm walk.c
gym-toolchain objcopy --only-keep-debug walk walk.debug
gym-toolchain strip walk
gym-toolchain gdb -q -batch -ex run -ex 'generate-core-file core' ./walk >/dev/null 2>&1
