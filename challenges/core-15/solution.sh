gdb -q -batch -ex bt ./importer core 2>/dev/null | grep -m1 'at importer\.c' | sed 's/.* in //; s/ (.*//' > out.txt
