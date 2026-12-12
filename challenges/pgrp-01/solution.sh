./farm &
sleep 0.3
ps -o pgid= -p $(pgrep -n -x sleep) | tr -d ' ' > out.txt
