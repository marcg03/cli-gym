# Answer: Find whose stack buffer overflowed

```sh
gdb ./greeter core     # bt: abort, __fortify_fail, __stack_chk_fail, then the culprit
```

- `-fstack-protector-strong` puts a random canary (from `AT_RANDOM`, which
  the kernel passes in the auxiliary vector) between a function's buffers and
  its return address; the epilogue checks it and calls `__stack_chk_fail`,
  which aborts. Detection happens when the function returns, not at the
  overflowing write.
- Without the protector the function returns to whatever overwrote the return
  address: the crash address is then made of your data, like `0x796e616d2d`
  (`-many` in ASCII, little-endian), and `bt` shows garbage.
- Nix's stdenv turns `stackprotector` on by default (`hardeningDisable` to
  drop it); a plain `gcc` call may not.

**Remember:** `stack smashing detected`: the frame calling `__stack_chk_fail` owns the overflowed buffer.
