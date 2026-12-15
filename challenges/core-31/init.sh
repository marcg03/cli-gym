gcc -g -O0 -o report report.c && rm report.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./report >/dev/null 2>&1
