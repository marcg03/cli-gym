ip -4 -o addr show lab7 | awk '{ print $4 }' | cut -d/ -f1 > out.txt
