# Answer: Let a sandbox write one folder

```sh
bwrap --ro-bind / / --dev /dev --bind /root/work /root/work "$@"
```

- `--bind SRC DEST` is read-write, `--ro-bind` read-only. Later mounts go on
  top of earlier ones, so the general ones come first.

**Remember:** `--bind SRC DEST` after `--ro-bind / /`.
