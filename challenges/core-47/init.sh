gcc -O0 -o orders orders.c && rm orders.c
strip orders
gdb -q -batch -ex run -ex 'generate-core-file core' ./orders >/dev/null 2>&1
