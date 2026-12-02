Create a network namespace `red` and connect it to the host with a veth pair:
`10.20.0.1/24` on the host side, `10.20.0.2/24` inside `red`. The host must be able
to ping `10.20.0.2`.
