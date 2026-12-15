gcc -g -O0 -Wl,--build-id -shared -fPIC -o lib/libgeo.so geo.c -lm
gcc -g -O0 -Wl,--build-id -o route route.c -Llib -lgeo -Wl,-rpath,'$ORIGIN/lib'
objcopy --only-keep-debug lib/libgeo.so incoming/4f1c
objcopy --only-keep-debug route incoming/9a07
strip lib/libgeo.so route
rm geo.c route.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./route >/dev/null 2>&1
