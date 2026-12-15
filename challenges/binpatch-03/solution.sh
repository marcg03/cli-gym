line=$(objdump -d batch | sed -n '/<main>:/,/^$/p' | grep -m1 -E 'cmpl +\$0xa,')
addr=$(echo "$line" | awk -F: '{gsub(/ /, "", $1); print $1}')
len=$(echo "$line" | awk -F'\t' '{print split($2, b, " ")}')
printf '\x64' | dd of=batch bs=1 seek=$((16#$addr + len - 1)) conv=notrunc status=none
