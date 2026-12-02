ip netns add red
ip link add veth0 type veth peer name veth1
ip link set veth1 netns red
ip addr add 10.20.0.1/24 dev veth0
ip link set veth0 up
ip -n red addr add 10.20.0.2/24 dev veth1
ip -n red link set veth1 up
