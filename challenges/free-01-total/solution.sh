free -m | awk '/^Mem:/ {print $2}' > out.txt
