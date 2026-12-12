git blame -w -L 4,4 --porcelain app.py | sed -n 's/^author //p' > out.txt
