# Answer: Draw a session as a process tree

```sh
ps --forest -s "$(ps -C supervisor -o sid= | tr -d ' ')" -o pid=,comm= > out.txt
```

- `--forest` and BSD `f` draw `\_` branches; `-H` only indents. Children
  follow their parent, so the tree replaces any sort.
- `ps -ef --forest` and `ps axjf` are the usual whole-system trees; `pstree`
  draws a compact one.

**Remember:** `ps --forest` (BSD `f`).
