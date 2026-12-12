# Answer: Dump only the first bytes

```sh
xxd -l 8 blob.bin > out.txt
```

- `-l N` stops after N bytes, `-s OFFSET` starts later. The first bytes name
  most formats: `7f 45 4c 46` is ELF.

**Remember:** `xxd -l N`, `-s offset`.
