# Answer: Dump one section's bytes

```sh
objdump -s -j .rodata agent > out.txt
```

- `-s` dumps section contents in hex and ASCII, `-j NAME` picks the section.
  `.rodata` holds string constants.

**Remember:** `objdump -s -j .section`.
