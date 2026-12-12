gdb -q -batch -ex run -ex 'info line *$pc' --args ./store 5 2>/dev/null | sed -n 's/^Line \([0-9]*\).*/\1/p' > out.txt
