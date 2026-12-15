# Answer: Recover a value the compiler optimized out

```sh
gdb ./sums core
#  x/i $pc        add -0x4(%rdi),%eax : rdi = &buf[i] + 4 (pointer walk)
#  disassemble    rcx = end of the loop = buf + len * 4, len = 4000000
#  p ($_siginfo._sifields._sigfault.si_addr - ($rcx - 4000000 * 4)) / 4
```

- With `-O2` the compiler keeps values only in registers, and only while it
  still needs them; the debug info then says `<optimized out>` for a variable
  that no longer has a location. Not a gdb bug.
- Here the loop was turned into a pointer walk: `rdi` advances 4 bytes per
  element, `rcx` holds the end pointer `buf + len * 4`, `rsi` still holds
  `len`. So `i = (fault address - start) / 4`, with `start = rcx - len * 4`.
- `len=len@entry=4000000` means gdb knows the value it had on entry. `-Og`
  keeps more variables visible; `-fvar-tracking-assignments` (on by default
  with `-g -O`) is what tracks them.

**Remember:** Optimized out: rebuild the value from registers and the loop's code (`disassemble`, `info registers`).
