gdb -q -batch -ex bt ./depot core 2>/dev/null | grep -m1 '^#0' | sed 's/.* in //; s/ (.*//' | awk -F:: '{print $(NF-1)}' > out.txt
