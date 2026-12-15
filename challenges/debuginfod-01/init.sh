pkill -x debuginfod 2>/dev/null || true
gcc -g -O0 -Wl,--build-id -o builds/walk walk.c
gcc -g -O0 -Wl,--build-id -o builds/hello hello.c
rm walk.c hello.c
