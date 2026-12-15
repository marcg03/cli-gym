# Answer: Read the instruction that crashed

```sh
gdb ./scale core       # then: x/i $pc
```

- `x` examines memory: `x/i` decodes it as instructions, `x/5i $pc-10` shows
  some before (they may decode wrong: x86 instructions have no fixed length),
  `x/8xb $sp` bytes in hex, `x/s` a string, `x/4gx` four 8-byte words.
- An `idiv` that crashes means SIGFPE (divide by zero); a `mov` with a memory
  operand that crashes means the pointer in its register was bad.
- `layout asm` or `disassemble` show the whole function, with `=>` at `$pc`.

**Remember:** `x/i $pc`: the instruction at the crash.
