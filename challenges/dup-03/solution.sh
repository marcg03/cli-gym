./server &
sleep 0.5
readlink /proc/$(pgrep -n -x sleep)/fd/1 > out.txt
