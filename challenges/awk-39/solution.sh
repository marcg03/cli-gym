awk '{ gsub(/[[:digit:]]/, "") } 1' scores.txt > out.txt
