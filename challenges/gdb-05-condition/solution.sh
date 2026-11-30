gdb -q -batch -ex 'break mix if i == 637' -ex run -ex 'print x' ./mix 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
