# Answer: Cut a sandbox off the network

```sh
bwrap --ro-bind / / --dev /dev --unshare-net "$@"
```

- A new network namespace with only `lo`, which bwrap brings up. `--share-net`
  undoes it after `--unshare-all`.

**Remember:** `--unshare-net`.
