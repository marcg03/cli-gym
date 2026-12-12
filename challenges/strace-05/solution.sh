strace -s 200 -e trace=write ./sender 2>&1 | sed -n 's/^write([0-9]*, "\([^"]*\)", [0-9]*).*/\1/p' > out.txt
