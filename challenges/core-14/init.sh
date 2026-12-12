mkdir v1 v2
gcc -g -O0 -Wl,--build-id -o v1/walk walk.c
sed 's/return n->v \* 3;/return n->v * 3 + 1;/' walk.c > v2.c
gcc -g -O0 -Wl,--build-id -o v2/walk v2.c
rm walk.c v2.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./v1/walk >/dev/null 2>&1
