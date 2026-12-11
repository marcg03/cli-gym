# Networking

## veth
What does the `veth` module provide?
---
Virtual Ethernet pairs: two linked interfaces where a frame sent into one
comes out of the other, like a cable. Made with `ip link add a type veth
peer name b`; the module loads on demand.

## veth-use (medium)
What are veth pairs used for?
---
Connecting a network namespace to the host or to a bridge: one end stays
outside, the other moves in (`ip link set b netns X`). Containers (Docker,
podman, systemd-nspawn) get their network this way. Deleting one end
deletes both.
