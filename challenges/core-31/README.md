# Answer: Find where the crashing function was called from

```sh
gdb ./report core      # then: bt  (or: up, info line *$pc / frame)
```

- `bt` already shows `at file:line` for every frame; frame 1's line is the
  call site (the line holding the call that hasn't returned yet).
- `up`/`down` move one frame, `frame N` jumps; `info frame` shows the saved
  return address, which is how the unwinder found the caller.

**Remember:** `up` (or `frame 1`) then `frame`: the caller's file:line.
