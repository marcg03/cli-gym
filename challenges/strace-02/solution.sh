strace -f -e trace=execve -o out.txt ./start.sh >/dev/null 2>&1
