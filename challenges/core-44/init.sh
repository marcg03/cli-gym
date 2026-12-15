gym-toolchain gcc -O0 -o tally tally.c && rm tally.c
gym-toolchain gdb -q -batch -ex run -ex 'generate-core-file core' ./tally >/dev/null 2>&1
