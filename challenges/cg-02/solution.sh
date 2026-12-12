cat /proc/$(systemctl show -p MainPID --value worker)/cgroup > out.txt
