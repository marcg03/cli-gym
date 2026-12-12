# Answer: Look at a file's bytes

```sh
xxd blob.bin > out.txt
```

- Each line: offset, 16 bytes in hex, then the printable ones as text (`.`
  for the others).

**Remember:** `xxd file`.
