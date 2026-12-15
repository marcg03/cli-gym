gdb -q -batch -ex bt ./greeter core 2>/dev/null | grep -m1 'at greeter\.c' | sed 's/.* in //; s/ (.*//' > out.txt
