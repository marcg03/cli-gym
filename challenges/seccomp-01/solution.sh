awk '/^Seccomp:/ { print $2 }' /proc/$(systemctl show -p MainPID --value worker)/status > out.txt
