echo /sys/fs/cgroup$(systemctl show -p ControlGroup --value shop-data-main.slice) > out.txt
