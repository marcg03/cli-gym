# Answer: Change a constant inside a binary

```sh
objdump -d batch | grep -B2 -A2 'cmp.*0xa'    # cmpl $0xa,-0x14(%rbp)  83 7d ec 0a
printf '\x64' | dd of=batch bs=1 seek=$((ADDRESS_OF_0a_BYTE)) conv=notrunc
```

- `cmpl $0xa,-0x14(%rbp)` is encoded `83 7d ec 0a`: opcode, ModRM, the
  displacement `-0x14`, and the immediate 10 as one signed byte. 100 (`0x64`)
  still fits in a signed byte; 200 wouldn't, and a longer encoding would shift
  every following byte (then you jump to a code cave instead).
- objdump's middle column is the instruction's bytes, so the immediate's file
  position is the instruction address plus its index there.
- `n > 10` compiles to `cmp $0xa` + `jle`: the constant you see is the one in
  the source.

**Remember:** Immediates sit in the instruction bytes: find `cmp $0xa` in `objdump -d`, rewrite its last byte.
