ip link add br0 type bridge
ip link set dummy0 master br0
ip link set dummy1 master br0
ip link set br0 up
