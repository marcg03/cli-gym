./run >/dev/null &
sleep 0.3
case $(cut -d' ' -f1 /proc/$(pgrep -n -x cat)/syscall) in 0) echo read ;; 275) echo splice ;; esac > out.txt
