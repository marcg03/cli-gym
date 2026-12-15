ps -eo pid=,stat= | awk '$2 ~ /^T/ {print $1}' > out.txt
