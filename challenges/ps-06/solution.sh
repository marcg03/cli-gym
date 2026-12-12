ps -eo stat=,ppid= | awk '$1 ~ /^Z/ {print $2; exit}' > out.txt
