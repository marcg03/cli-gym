awk '{sum += $2} END {print sum / NR}' sales.txt > out.txt
