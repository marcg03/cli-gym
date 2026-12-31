gdb -q -batch -ex run -ex 'python print(gdb.selected_frame().name())' ./reporter 2>/dev/null | tail -n 1 > out.txt
