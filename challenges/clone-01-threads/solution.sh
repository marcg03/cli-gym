./pool &
sleep 0.3
ps -o nlwp= -p $(pgrep -n -x pool) | tr -d ' ' > out.txt
