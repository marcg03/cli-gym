top -b -d 0.5 -n 6 -p "$(pgrep cruncher)" | awk '$1 ~ /^[0-9]+$/ {print $9}' > out.txt
