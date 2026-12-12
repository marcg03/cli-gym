./spawn
ps -o ppid= -p "$(cat child.pid)" | tr -d " " > out.txt
