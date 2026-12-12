systemd-analyze security --no-pager | awk 'NR > 1 && $2 ~ /^[0-9.]+$/ { print $2, $1 }' | sort -n | head -1 | cut -d' ' -f2 > out.txt
