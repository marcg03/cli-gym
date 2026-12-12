# Answer: Fix a bind that disappears

```sh
bwrap --ro-bind / / --dev /dev --tmpfs /root --bind /root/work /root/work "$@"
```

- bwrap mounts in the order of the options, each on top of the earlier ones:
  `--tmpfs /root` after the bind covered it. General first, specific last.

**Remember:** bwrap mounts in order: later options cover earlier ones.
