./worker &
sleep 0.3
grep SigIgn /proc/$(pgrep -n -x sleep)/status
echo USR2 > out.txt
