# Answer: Read the crashing registers without a debugger

```sh
eu-readelf -n core | grep rip
```

- The registers are in the core's `NT_PRSTATUS` note, one per thread, written
  by the kernel (or gdb's `generate-core-file`). The first one is the thread
  that got the signal.
- `eu-readelf -n` (elfutils) decodes it: signal (`cursig`), pid, every
  register. GNU `readelf -n` only lists the note and its size, and dumps raw
  bytes for notes it can't parse.
- `eu-stack --core core -e walk` gives a backtrace without gdb, too.

**Remember:** `eu-readelf -n core`: decodes the notes, registers of every thread included.
