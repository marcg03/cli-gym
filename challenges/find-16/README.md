# Answer: Find world-writable files

```sh
find site -type f -perm -o+w > out.txt       # or -perm -002
```

- `-perm -MODE`: all these bits set. `-perm /MODE`: any of them. `-perm MODE`:
  exactly. Also: `-perm -4000` setuid files.

**Remember:** `-perm -o+w` all bits, `/` any, plain exact.
