# Answer: Read a running program's variable without a debugger

```sh
pid=$(pgrep -x meter)
nm /tmp/.gym/meter | grep calibration            # offset in the file's numbering
grep meter /proc/$pid/maps | head -1             # load base (PIE)
xxd -s $((BASE + OFFSET)) -l 8 -e -g 8 /proc/$pid/mem
```

- `/proc/PID/mem` (kernel) is the process's memory as a file: seek to an
  address and read or write. Unmapped addresses fail with EIO.
- Access needs the same right as attaching a debugger (ptrace access mode
  `ATTACH`): same user and not more privileged, or `CAP_SYS_PTRACE`, plus
  Yama's `kernel.yama.ptrace_scope` rules.
- `xxd -s` and `dd skip=` take the huge offsets fine; `-e -g 8` prints an
  8-byte little-endian number.

**Remember:** address = load base (`/proc/PID/maps`) + symbol offset (`nm`); read it from `/proc/PID/mem`.
