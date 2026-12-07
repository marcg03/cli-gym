gcc -g -O0 -o importer importer.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./importer >/dev/null 2>&1
