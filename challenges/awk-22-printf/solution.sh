awk '{printf "%-10s%.2f\n", $1, $2}' prices.txt > out.txt
