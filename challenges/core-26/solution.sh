gdb -q -batch -ex 'p $pc' ./parse core 2>/dev/null | sed -n 's/^\$1 = (void (\*)()) \(0x[0-9a-f]*\).*/\1/p' > out.txt
