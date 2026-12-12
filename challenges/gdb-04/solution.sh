gdb -q -batch -ex run -ex up -ex 'print i' ./walk 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
