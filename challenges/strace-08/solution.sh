ps -o comm= -p "$(awk '/^TracerPid:/ {print $2}' /proc/"$(pgrep -x worker)"/status)" > out.txt
