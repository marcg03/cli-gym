ps --ppid "$(pgrep -x supervisor)" --delimiter , -o pid,ppid,comm > out.txt
