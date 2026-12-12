# Answer: Run a sandbox as another uid

```sh
bwrap --ro-bind / / --dev /dev --unshare-user --uid 1000 --gid 1000 "$@"
```

- `--uid` and `--gid` need a user namespace (`--unshare-user`). Unprivileged,
  bwrap maps only your own uid to the one you ask for.

**Remember:** `--unshare-user --uid N --gid N`.
