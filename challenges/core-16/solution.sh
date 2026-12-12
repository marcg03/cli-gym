gdb -q -batch -ex 'bt 10' ./deep core 2>/dev/null | grep -o ' in [a-z_]* \| [a-z_]* (' | tr -d ' (' | sed 's/^in//' | sort | uniq -c | sort -rn | awk 'NR == 1 {print $2}' > out.txt
