gdb -q -batch -ex 'break free' -ex run -ex up -ex 'print *readings@12' ./sensor 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
