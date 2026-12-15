# Answer: Find every process using a folder tree

```sh
lsof -t +D spool | sort -n > out.txt
```

- `lsof spool` alone only finds processes using the folder itself (as their
  working folder, say), not files inside it.
- `+D` walks the whole tree (slow on big trees); `+d` one level. A working
  folder (`cwd` in the FD column) counts as open.
- On a mount point, `lsof /mnt` lists everything open on that file system.

**Remember:** `lsof +D DIR` searches DIR and everything below it; `+d DIR` only DIR's own entries.
