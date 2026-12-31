gcc -g -O0 -o shop shop.c
gdb -q -batch -ex 'break close_day' -ex run -ex 'generate-core-file core.dump' ./shop >/dev/null 2>&1
