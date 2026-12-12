# Answer: Show characters and escapes

```sh
od -c line.txt > out.txt
```

- `od -c` shows each byte as a character or a C escape: tabs, `\r` from Windows
  files, `\0`. `od -An -tx1` gives plain hex bytes. od is in coreutils, so it's
  always there.

**Remember:** `od -c`.
