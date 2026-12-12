./pair &
sleep 0.3
ino=$(readlink /proc/$(pgrep -fx 'sleep 601')/fd/1)
for p in $(pgrep -x sleep); do if [ "$(readlink /proc/$p/fd/0)" = "$ino" ]; then echo $p; fi; done > out.txt
