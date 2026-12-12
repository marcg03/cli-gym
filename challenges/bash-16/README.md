# Answer: Change folder only for a moment

```sh
(cd logs && cat *.log) > out.txt
```

- `( ... )` runs the commands in a subshell, a copy of your shell. Its cd and
  variables vanish when it ends.

**Remember:** `(cd dir && cmd)` leaves your shell where it was.
