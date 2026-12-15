# Answer: Tell why an address faulted

```sh
gdb ./label core       # then: p $_siginfo.si_code   (2 = SEGV_ACCERR)
```

- The kernel fills `siginfo` when its page fault handler can't resolve the
  fault (kernel side): `si_code` 1 `SEGV_MAPERR` means no mapping at that
  address, 2 `SEGV_ACCERR` means a mapping exists but forbids the access, here
  a write to a string literal in read-only `.rodata`. `si_addr` is the address.
- The core keeps it in the `NT_SIGINFO` note; gdb shows it as `$_siginfo`.
- Writable copy: `char s[] = "..."` (an array on the stack) instead of
  `char *s = "..."`.

**Remember:** `p $_siginfo.si_code`: 1 SEGV_MAPERR (nothing mapped), 2 SEGV_ACCERR (mapped, wrong permission).
