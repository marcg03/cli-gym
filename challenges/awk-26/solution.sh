awk -v OFS=, '{$1 = $1} 1' staff.txt > out.txt
