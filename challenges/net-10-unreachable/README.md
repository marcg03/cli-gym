# Answer: Fix an unreachable network

```sh
ip route get 10.30.0.2     # RTNETLINK answers: Network is unreachable: no route
ip -br addr                # veth0 DOWN 10.30.0.1/24
ip link set veth0 up       # the connected route appears with the link
```

- "Network is unreachable" comes from your own machine: no route for the address.
  Check the routes, and whether the interface that should give it is up.
- "No route to host" or a timeout means the route exists but nobody answers.

**Remember:** "Network is unreachable": `ip route get`, then `ip -br link`.
