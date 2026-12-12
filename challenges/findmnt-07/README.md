# Answer: List the read-only mounts

```sh
findmnt -rn -O ro -o TARGET > out.txt
findmnt -O ro                     # mounts whose options include ro
findmnt -O ro,noatime             # both
findmnt -O nosuid -t tmpfs        # combines with the other filters
```

- `-O` matches mount options, so a script can check a mount is `ro` or `noexec`
  without parsing the OPTIONS column.

**Remember:** `findmnt -O option`.
