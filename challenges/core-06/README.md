# Answer: List the files mapped in a core

```sh
gdb ./loader core      # then: info proc mappings
```

- A core lists every memory mapping of the process, with the file behind each
  file-backed one (its `NT_FILE` note): the program, its libraries, and here
  `zone-c.dat`. The crash was a write to that read-only mapping (SIGSEGV with
  `SEGV_ACCERR`).
- `info proc mappings` reads that list; the same as `/proc/PID/maps` of a live
  process.

**Remember:** `info proc mappings` on a core.
