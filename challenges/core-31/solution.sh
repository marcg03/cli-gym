gdb -q -batch -ex 'frame 1' ./report core 2>/dev/null | grep -o 'report\.c:[0-9]*' | tail -1 > out.txt
