z=$(ps -eo pid=,stat= | awk '$2 ~ /^Z/ {print $1; exit}')
ps -o ppid= -p "$z" | tr -d ' ' > out.txt
