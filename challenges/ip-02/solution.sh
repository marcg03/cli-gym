ip -4 -o addr show dev lo | awk '{print $4}' > out.txt
