gdb -q -batch -ex bt ./session core 2>/dev/null | grep -m1 'at session\.c' | sed 's/.* in //; s/ (.*//' > out.txt
