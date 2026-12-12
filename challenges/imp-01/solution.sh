findmnt -rno TARGET,SOURCE | awk '$2 ~ /^\/dev\/vda\[/ { print $1 }' > out.txt
