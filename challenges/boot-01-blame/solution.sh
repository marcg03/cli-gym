systemd-analyze blame --no-pager | awk 'NR == 1 { print $2 }' > out.txt
