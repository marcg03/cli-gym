python3 -m py_compile deploy.py 2>&1 | sed -n 's/.*line \([0-9]*\).*/\1/p' | head -n 1 > out.txt
