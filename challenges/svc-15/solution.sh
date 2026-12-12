systemctl list-unit-files --type=service --state=enabled --no-legend | awk '{print $1}' > out.txt
