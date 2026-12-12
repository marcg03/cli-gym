ls
cat orders.csv
awk -F, '$3 > 100 {print $1}' orders.csv | sort > big-orders.txt
rm big-orders.txt
clear
