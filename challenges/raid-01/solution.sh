awk '/^md0/ { print $4 }' /proc/mdstat > out.txt
