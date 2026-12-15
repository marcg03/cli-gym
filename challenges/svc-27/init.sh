systemctl start alpha
systemctl show -p ActiveEnterTimestampMonotonic --value alpha > /run/alpha.t0
