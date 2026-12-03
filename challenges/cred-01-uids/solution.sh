awk '/^Uid:/ { print $2; print $3 }' /proc/$(systemctl show -p MainPID --value worker)/status > out.txt
