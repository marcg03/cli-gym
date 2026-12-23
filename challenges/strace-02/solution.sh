strace -f -e trace=execve -o out.txt ./start.sh >/dev/null 2>&1
p=$(awk '/exited with [1-9]/ {print $1}' out.txt)
grep "^$p .*execve(" out.txt | grep -o '\[.*\]' | tr -d '[]",' > culprit.txt
