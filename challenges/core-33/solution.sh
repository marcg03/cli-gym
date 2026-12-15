base=$(gdb -q -batch -ex 'info proc mappings' ./walk core 2>/dev/null | awk '$5 ~ /\/walk$/ {print $1; exit}')
gdb -q -batch -ex "p/x \$pc - $base" ./walk core 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
