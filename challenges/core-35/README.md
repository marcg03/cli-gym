# Answer: Find the register that held a bad pointer

```sh
gdb ./scan core        # then: x/i $pc   ->  mov 0x8(%rdx),%eax
                       #       p $rdx    ->  0
```

- AT&T syntax (gdb's default): `mov 0x8(%rdx),%eax` reads 4 bytes at
  `rdx + 8` into `eax`; the register in parentheses is the pointer. Intel
  syntax (`set disassembly-flavor intel`) writes it `mov eax, [rdx+0x8]`.
- A small fault address (`$_siginfo._sifields._sigfault.si_addr` = 0x8) plus
  a register holding 0 means a field read through a NULL struct pointer; the
  offset tells which field.
- Without symbols this is often the fastest way in: the faulting instruction,
  then where that register's value came from (`x/20i $pc-40`).

**Remember:** `x/i $pc`, read the memory operand `off(%reg)`, then `p $reg`.
