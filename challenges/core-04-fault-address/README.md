# Answer: Find the address that faulted

```sh
gdb ./stock core       # then: print $_siginfo._sifields._sigfault.si_addr
```

- The kernel records why it sent the signal in a siginfo, saved in the core.
  `$_siginfo` shows it: the signal, a code (`SEGV_MAPERR`: nothing is mapped
  there, `SEGV_ACCERR`: mapped, but not for that access), and the faulting
  address.
- 0x10 is not NULL itself but a small offset from it: `it` was NULL and
  `count` sits 16 bytes into `struct item`. A small address means a field of
  a NULL struct pointer; a wild, large one means a garbage pointer.

**Remember:** `print $_siginfo._sifields._sigfault.si_addr`.
