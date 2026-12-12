awk '{count[$1]++} END {for (u in count) print u, count[u]}' visits.txt > out.txt
