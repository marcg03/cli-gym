awk -F: '{print $1, $7}' passwd.txt > out.txt
