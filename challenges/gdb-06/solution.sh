gdb -q -batch -ex 'watch limit' -ex run -ex 'info line *$pc' ./limits 2>/dev/null | grep -v '^[0-9]' | sed -n 's/^Line \([0-9]*\).*/\1/p' | head -n 1 > out.txt
