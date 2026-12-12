awk '{sum += $2} END {print sum}' sales.txt > out.txt
