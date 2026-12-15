awk -F, -v OFS=, '{print $3, $1}' people.csv > out.txt
