gdb -q -batch -ex 'print pending' ./queue core.dump 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
