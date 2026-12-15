gdb -q -batch -ex 'x/i $pc' ./scale core 2>/dev/null | sed -n 's/^=> 0x[0-9a-f]* <[^>]*>:[[:space:]]*\([a-z0-9]*\).*/\1/p' > out.txt
