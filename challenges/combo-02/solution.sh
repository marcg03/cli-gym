awk '{print $1}' access.log | sort | uniq -c | sort -rn | head -n 3 > out.txt
