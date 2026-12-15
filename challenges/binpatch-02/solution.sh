line=$(objdump -d gate | sed -n '/<main>:/,/^$/p' | grep -A3 'call.*<check_license>' | grep -m1 -E '\sje\s')
addr=$(echo "$line" | awk -F: '{gsub(/ /, "", $1); print $1}')
printf '\x75' | dd of=gate bs=1 seek=$((16#$addr)) conv=notrunc status=none
