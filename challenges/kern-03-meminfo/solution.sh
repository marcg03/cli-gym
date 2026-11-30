awk '/^MemTotal:/ { print $2 }' /proc/meminfo > out.txt
