# Answer: Let an nsjail write one folder

```sh
nsjail -Mo -Q -c / -E PATH -B /root/work -- "$@"
```

- `-B SRC[:DEST]` binds read-write, `-R SRC[:DEST]` read-only. Without `-c`,
  the root is empty and only these mounts exist.

**Remember:** `-B SRC`, `-R SRC`.
