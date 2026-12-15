# Answer: Patch the code of a running program

```sh
objdump -d /tmp/.gym/guard | grep -A3 'call.*<token_ok>'   # test %eax,%eax ; je ...
pid=$(pgrep -x guard)
# je (0x74) -> jne (0x75), at load base + the je's offset
printf '\x75' | dd of=/proc/$pid/mem bs=1 seek=$((BASE + OFFSET)) conv=notrunc
```

- Code pages are mapped read and execute only, yet the write works: the
  kernel accesses `/proc/PID/mem` like ptrace does (`FOLL_FORCE`), making a
  private copy of the page (copy on write). The file on disk is untouched.
  That's also how gdb writes breakpoints.
- Some kernels are built or booted to refuse it (`proc_mem.force_override=never`,
  Linux 6.12+): then only ptrace pokes work.
- Live patching for real (kpatch, livepatch for the kernel; hot patching
  services) redirects whole functions instead of flipping jumps.

**Remember:** `/proc/PID/mem` writes even read-only code pages (the kernel forces it, like a debugger).
