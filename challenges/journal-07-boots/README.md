# Answer: List the boots

```sh
journalctl --list-boots > out.txt
```

- Each boot has an offset (0 now, -1 the one before) and an ID. `-b` is this
  boot, `-b -1` the previous one: where to look after a crash.

**Remember:** `journalctl --list-boots`, `-b -1`.
