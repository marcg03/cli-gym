# Answer: Give a sandbox its own hostname

```sh
bwrap --ro-bind / / --dev /dev --unshare-uts --hostname box "$@"
```

- `--hostname` needs a UTS namespace: without `--unshare-uts` bwrap refuses.

**Remember:** `--unshare-uts --hostname NAME`.
