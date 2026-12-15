awk 'NR == FNR {name[$1] = $2; next} {print $1, name[$2]}' customers.txt orders.txt > out.txt
