# Answer: Find which module a crash is in

```sh
gdb ./tally core       # then: info symbol $pc   (or: info sharedlibrary, bt)
```

- `info symbol ADDR` names the symbol and the object file an address falls in;
  `info sharedlibrary` lists every library with its address range;
  `info proc mappings` shows all mappings, from the core's `NT_FILE` note.
- A crash inside libc is almost never a libc bug: a caller passed it a bad
  pointer (here `strlen(NULL)`). Walk up to the first frame of your program.
- Library frames keep their names even when your program is stripped: shared
  libraries must keep their exported symbols (`.dynsym`) for dynamic linking.

**Remember:** `info symbol $pc`: which symbol and which file an address belongs to.
