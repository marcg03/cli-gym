lsns -t net -n -o NS,PID | awk -v h="$(readlink /proc/1/ns/net | tr -dc 0-9)" '$1 != h { print $2 }' | head -1 > out.txt
