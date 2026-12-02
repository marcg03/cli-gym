# Answer: Disassemble one function

```sh
objdump -d --disassemble=checksum app > out.txt
```

- `--disassemble=SYMBOL` limits `-d` to one function; add `-S` (with `-g`) to
  interleave source, `--no-show-raw-insn` to hide the bytes. gdb:
  `disassemble checksum`.

**Remember:** `objdump -d --disassemble=func`.
