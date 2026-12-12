# Answer: Find the shown virtual terminal

```sh
fgconsole > out.txt
```

- `fgconsole` prints the number of the foreground VT, the one on the screen.
  `fgconsole --next-available` prints the first free one.
- Your login here is on a serial console (`tty` says `/dev/ttyS0` or similar),
  not on a VT, so switching VTs doesn't touch it.

**Remember:** `fgconsole` prints the shown VT.
