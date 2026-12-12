# Answer: Drop root's capabilities in a sandbox

```sh
bwrap --ro-bind / / --dev /dev --cap-drop ALL "$@"
```

- Run by root, bwrap keeps root's capabilities; unprivileged, it drops them.
  `--cap-drop` and `--cap-add` adjust (`ALL` or names like `CAP_NET_RAW`).

**Remember:** `--cap-drop ALL`.
