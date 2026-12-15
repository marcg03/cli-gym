# Answer: Change a running program's variable without a debugger

```sh
pid=$(pgrep -x meter)
# address of ready = base from /proc/$pid/maps + offset from nm
printf '\x01' | dd of=/proc/$pid/mem bs=1 seek=$((BASE + OFFSET)) conv=notrunc
```

- Writing one byte is enough: `int` is little-endian, so 01 00 00 00 is 1.
- The kernel writes into the process's pages directly; the program sees the
  new value on its next read (`volatile` keeps the compiler from caching it in
  a register, which would make the write invisible).
- Same permission check as reading: ptrace access mode `ATTACH`.

**Remember:** Write the bytes at base + offset into `/proc/PID/mem` (`dd seek= conv=notrunc`).
