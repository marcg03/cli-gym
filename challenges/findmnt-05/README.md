# Answer: List the mounts of one type

```sh
findmnt -t tmpfs                    # only tmpfs mounts
findmnt -t ext4,xfs                 # several types
findmnt -t notmpfs,noproc           # every type but these
findmnt -rn -t tmpfs -o TARGET > out.txt      # only the mount points, one per line
```

**Remember:** `findmnt -t type`.
