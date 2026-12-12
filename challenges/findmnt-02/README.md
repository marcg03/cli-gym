# Answer: Find which mount holds a path

```sh
findmnt -n -o TARGET -T notes.txt > out.txt
findmnt -n -o TARGET -T /root/notes.txt
```

- `-T PATH` finds the mount containing any path, not only mount points. `df PATH`
  answers the same with sizes.

**Remember:** `findmnt -T path`.
