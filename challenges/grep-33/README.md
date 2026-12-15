# Answer: Read text out of a binary file

```sh
grep -a token data/dump.bin > out.txt
```

- A NUL byte (or invalid text in the locale) makes grep call a file binary
  and print only a notice. `-a` (`--text`) prints the lines anyway, NULs
  included; `-I` skips binary files instead.
- `strings FILE | grep token` gets only the printable runs.

**Remember:** `grep -a`: treat binary as text.
