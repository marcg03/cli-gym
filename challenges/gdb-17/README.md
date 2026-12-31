# Answer: Name the crashing function despite noisy output

```sh
gdb -q -batch -ex run -ex 'python print(gdb.selected_frame().name())' ./reporter 2>/dev/null | tail -n 1 > out.txt
```

- `python CODE` runs Python inside gdb, where the `gdb` module is already
  imported. `gdb.selected_frame()` is the frame `bt` marks `#0` (until you use
  `up`); `.name()` is its function, `.older()` its caller, `.find_sal().line`
  its line.
- `bt` is text for people: the address (and the word `in`) is missing when gdb
  stops at the start of a line, and the program prints into the same stream.
- `tail -n 1` keeps the last line, which is yours: it ran after the program.

**Remember:** `python print(gdb.selected_frame().name())`.
