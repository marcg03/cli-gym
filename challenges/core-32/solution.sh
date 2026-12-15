gdb -q -batch -ex 'info symbol $pc' ./tally core 2>/dev/null | tail -1 | grep -o '[^/]*$' > out.txt
