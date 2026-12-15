ps -eo pid=,args= | awk '$0 ~ /janitor[.]py/ {print $1}' > out.txt
