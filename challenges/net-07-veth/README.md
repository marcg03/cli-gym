# Answer: Connect a namespace with a veth pair

```sh
ip netns add red
ip link add veth0 type veth peer name veth1    # a virtual cable with two ends
ip link set veth1 netns red                    # move one end into red
ip addr add 10.20.0.1/24 dev veth0 && ip link set veth0 up
ip -n red addr add 10.20.0.2/24 dev veth1 && ip -n red link set veth1 up
ping 10.20.0.2
```

- That's how container networking works: one veth end in the container, the other
  on a bridge on the host (`docker0`, `cni0`, `podman0`).
- `ip -n red ...` is short for `ip netns exec red ip ...`.

**Remember:** `ip link add a type veth peer name b`, `ip link set b netns ns`.
