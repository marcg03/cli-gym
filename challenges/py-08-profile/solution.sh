python3 -m cProfile -s tottime slow.py 2>/dev/null | awk '/slow.py/ {sub(/.*\(/, ""); sub(/\).*/, ""); print; exit}' > out.txt
