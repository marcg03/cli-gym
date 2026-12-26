find srv -type f -printf '%T@ %p\n' | sort -nr | head -n 3 | cut -d' ' -f2- > out.txt
