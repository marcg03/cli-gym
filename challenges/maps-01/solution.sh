./run &
sleep 0.3
awk '$6 ~ /\.so/ { print $6 }' /proc/$(pgrep -n -x sleep)/maps | sort -u > out.txt
