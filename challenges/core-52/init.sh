gcc -g -O0 -fstack-protector-strong -o greeter greeter.c && rm greeter.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./greeter >/dev/null 2>&1
