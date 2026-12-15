ps --ppid "$(pgrep -x supervisor)" -o pid= > out.txt
