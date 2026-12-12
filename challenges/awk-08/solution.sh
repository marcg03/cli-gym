awk -v OFS=, '{print $1, $3}' staff.txt > out.txt
