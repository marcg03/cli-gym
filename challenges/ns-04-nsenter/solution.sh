nsenter -t "$(systemctl show -p MainPID --value isolated)" -n ip -o link | awk -F': ' '{ print $2 }' > out.txt
