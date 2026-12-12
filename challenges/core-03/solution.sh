gdb -q -batch -ex 'frame function print_report' -ex 'print printed' ./report core 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
