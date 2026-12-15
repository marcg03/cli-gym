ip addr add 10.30.0.1/32 dev lo 2>/dev/null || true
ip addr add 10.31.0.1/32 dev lo 2>/dev/null || true
ip route add 172.16.0.0/12 dev lo src 10.30.0.1 2>/dev/null || true
ip route add 172.20.0.0/16 dev lo src 10.31.0.1 2>/dev/null || true
