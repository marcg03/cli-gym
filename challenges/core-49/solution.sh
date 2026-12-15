gdb -q -batch -ex 'frame 1' -ex 'p w->id' ./pool core 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
