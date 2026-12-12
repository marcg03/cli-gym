awk -F, '$3 > 100 {print $1}' orders.csv | sort > big-orders.txt
