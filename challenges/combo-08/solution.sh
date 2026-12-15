find srv -type f -printf '%s %p\n' | sort -nr | head -n 5 > out.txt
