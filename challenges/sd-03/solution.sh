systemd-analyze blame | awk 'NR == 1 {print $2}' > out.txt
