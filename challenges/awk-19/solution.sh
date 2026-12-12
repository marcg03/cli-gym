awk '$2 > max {max = $2} END {print max}' sales.txt > out.txt
