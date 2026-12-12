# Answer: Run a program on another VT

```sh
openvt -c 5 -- top
```

- `openvt` starts a command with a VT as its terminal: `-c N` picks the VT
  (else the first free one), `-s` also switches to it, `-w` waits for the
  command to end.
- `deallocvt` later frees VTs nothing uses any more.

**Remember:** `openvt -c N -- cmd`.
