gdb -q -batch -ex 'break check' -ex run -ex 'print code' ./vault 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
