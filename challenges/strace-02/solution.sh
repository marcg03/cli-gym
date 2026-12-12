strace -f -e trace=execve -o out.txt sh start.sh >/dev/null 2>&1
