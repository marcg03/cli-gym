./loader > /dev/null 2>&1 &
sleep 3
pid=$(pgrep -x loader)
awk '/^pos:/ { print $2 }' "/proc/$pid/fdinfo/3" > out.txt
