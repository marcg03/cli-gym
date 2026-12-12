awk '{total[$2] += $3} END {for (t in total) print t, total[t]}' staff.txt > out.txt
