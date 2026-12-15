top -b -n 1 -o RES | awk '$1 ~ /^[0-9]+$/ {print $1; exit}' > out.txt
