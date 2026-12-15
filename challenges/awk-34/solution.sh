awk '{print $1, split($2, g, ",")}' groups.txt > out.txt
