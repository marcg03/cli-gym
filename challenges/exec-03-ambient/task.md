Start `/root/serve` as the user `nobody` so that it can still bind port 80,
without giving the file a capability: it must keep `CAP_NET_BIND_SERVICE` across
the exec.
