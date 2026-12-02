python3 -m unittest discover -s tests 2>&1 | sed -n 's/^FAIL: \([a-z_]*\).*/\1/p' > out.txt
