capsh --decode=$(awk '/^CapEff/ { print $2 }' /proc/$(systemctl show -p MainPID --value worker)/status) | sed 's/.*=//' > out.txt
