# Answer: Get plain hex

```sh
xxd -p key.bin | tr -d '\n' > out.txt
```

- `-p` prints plain hex, 30 bytes per line. Join the lines with `tr -d '\n'`.
  `xxd -i` writes a C array.

**Remember:** `xxd -p`.
