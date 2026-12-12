./run &
sleep 0.3
ps -o rss= -p $(pgrep -n -x sleep) | tr -d ' ' > out.txt
