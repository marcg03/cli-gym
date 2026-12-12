awk '{gsub(/,/, "", $2); sum += $2} END {print sum}' amounts.txt > out.txt
