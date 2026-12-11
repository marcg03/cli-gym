# Answer: Cut a container off the network

```sh
systemd-nspawn -q -P -D /srv/ct --private-network "$@"
```

- nspawn shares the host network unless asked: `--private-network` gives only
  `lo`; `--network-veth` (`-n`) adds a veth pair to the host, `--network-bridge=`
  plugs it into a bridge.

**Remember:** `--private-network`.
