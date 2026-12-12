# Answer: Read a caller's variable in a core

```sh
gdb ./report core      # then: bt, frame 1 (or up), print printed
```

- `print` looks in the selected frame, which starts at `#0`, the innermost
  (`format_row`). Move to the caller with `up` or `frame N` (or
  `frame function NAME`), then print its locals. `info locals` lists them all,
  `bt full` prints every frame with its locals at once.

**Remember:** `frame N` / `up`, then `print var`; `bt full`.
