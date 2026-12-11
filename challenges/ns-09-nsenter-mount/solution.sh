nsenter -t "$(systemctl show -p MainPID --value vault)" -m cat /tmp/key > out.txt
