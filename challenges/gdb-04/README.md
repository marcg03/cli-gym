# Answer: Inspect a caller's variables

```sh
gdb -q -batch -ex run -ex up -ex 'print i' ./walk 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
```

- After a stop, `bt` lists the frames, `up`/`down` or `frame N` moves between
  them, and `print`, `info locals`, `info args` then read that frame's
  variables. Here: 6.

**Remember:** `up`/`frame N`, then `info locals`.
