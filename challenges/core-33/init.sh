gcc -O0 -o walk walk.c && rm walk.c
strip walk
gdb -q -batch -ex run -ex 'generate-core-file core' ./walk >/dev/null 2>&1
