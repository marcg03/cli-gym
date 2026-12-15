ip addr add 10.1.2.3/24 dev lo 2>/dev/null || true
ip route add 192.168.50.0/24 via 10.1.2.1 dev lo 2>/dev/null || true
