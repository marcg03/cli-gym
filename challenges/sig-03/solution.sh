set -m
./farm &
sleep 0.3
kill -- -$(ps -o pgid= -p $(pgrep -n -x sleep) | tr -d ' ')
sleep 0.3
echo "kill -- -123" >> .bash_history
