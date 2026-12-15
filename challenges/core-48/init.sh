gcc -g -O0 -o session session.c && rm session.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./session >/dev/null 2>&1
