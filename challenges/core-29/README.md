# Answer: Follow pointers in a core

```sh
gdb ./jobs core        # then: bt, frame N, p j->owner->name
```

- `p *j` prints the whole struct, `p *j->owner` the next one, `p j->owner->name`
  one field: a core holds the heap and the stack, so you can walk any pointer
  that was valid when the program died.
- `set print pretty on` puts one field per line.
- A pointer into memory the core doesn't hold (file-backed pages that weren't
  dumped, see `coredump_filter`) prints `Cannot access memory at address`.

**Remember:** `p j->owner->name` / `p *j`: print through pointers in a core frame.
