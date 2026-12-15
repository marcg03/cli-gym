ip route add default via 10.1.2.254 dev lo table 100
ip rule add from 10.1.2.4 table 100
