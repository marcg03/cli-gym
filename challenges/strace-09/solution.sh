c=$(awk '/maintenance.flag/ {print $1}' trace.txt)
p=$(awk -v c="si_pid=$c," 'index($0, c) {print $1}' trace.txt)
grep "^$p .*execve(" trace.txt | grep -o '\[.*\]' | tr -d '[]",' > out.txt
