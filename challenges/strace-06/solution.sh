strace -y -e trace=write ./notify 2>&1 | sed -n 's/^write([0-9]*<\([^>]*\)>, "ALERT.*/\1/p' > out.txt
