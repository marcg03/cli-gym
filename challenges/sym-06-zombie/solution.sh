kill $(ps -eo ppid=,stat= | awk '$2 ~ /^Z/ { print $1 }')
