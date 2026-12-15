gdb -q -batch -ex 'x/i $pc' ./scan core 2>/dev/null | grep '^=>' | grep -o '(%[a-z0-9]*' | head -1 | tr -d '(%' > out.txt
