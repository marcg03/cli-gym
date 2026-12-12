strace -f -e trace=dup2 bash -c 'ls /nope 2>&1 >/dev/null; true' 2>&1 | grep -o 'dup2([0-9]*, [0-9]*)' > out.txt
