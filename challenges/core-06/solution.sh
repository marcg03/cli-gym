gdb -q -batch -ex 'info proc mappings' ./loader core 2>/dev/null | grep -o 'zone-.\.dat' | sort -u > out.txt
