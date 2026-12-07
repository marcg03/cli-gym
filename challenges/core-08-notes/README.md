# Answer: Count the threads in a core

```sh
readelf -n core | grep -c NT_PRSTATUS
```

- A core is an ELF file (`readelf -h`: Type CORE) made of segments: one `LOAD`
  per memory mapping that was dumped (`readelf -l`), and one `NOTE` segment
  with the process state (`readelf -n`).
- The notes: one `NT_PRSTATUS` per thread (its registers, its id, the
  signal), `NT_PRPSINFO` (command, state, uid), `NT_SIGINFO` (why the signal
  came), `NT_AUXV`, `NT_FILE` (the mapped files) and the FPU registers.

**Remember:** `readelf -n core`: one `NT_PRSTATUS` per thread.
