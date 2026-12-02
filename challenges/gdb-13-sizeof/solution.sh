gdb -q -batch -ex 'print sizeof(struct packet)' ./net 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
