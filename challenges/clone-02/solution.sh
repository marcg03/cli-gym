./pool &
sleep 0.3
ps -T -o spid=,comm= -p $(pgrep -n -x pool) | awk '$2 == "flusher" { print $1 }' > out.txt
