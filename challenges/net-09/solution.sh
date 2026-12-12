ss -Hltnp | grep "pid=$(systemctl show -p MainPID --value web)," | awk '{ print $4 }' | sed 's/.*://' > out.txt
