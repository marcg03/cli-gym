git blame -C --line-porcelain util.py | sed -n 's/^author //p' | sed -n 4p > out.txt
