base=$(gdb -q -batch -ex 'info proc mappings' ./depot core 2>/dev/null | awk '$5 ~ /\/depot$/ {print $1; exit}')
off=$(gdb -q -batch -ex "p/x \$pc - $base" ./depot core 2>/dev/null | sed -n 's/^\$1 = 0x//p')
nm -n build/depot | awk -v o=$((16#$off)) '$2 ~ /^[tTwW]$/ && strtonum("0x" $1) <= o {s = $3} END {print s}' | c++filt | sed 's/(.*//' > out.txt
