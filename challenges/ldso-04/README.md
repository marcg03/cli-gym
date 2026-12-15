# Answer: Run a program that isn't executable

```sh
"$(readelf -l report | sed -n 's/.*interpreter: \(.*\)]/\1/p')" ./report > out.txt
```

- `execve` (kernel) checks the execute bit on the file it is given. Run as
  `ld.so ./report`, the program the kernel executes is `ld.so`, which then
  `mmap`s `report` like a library: only read permission is needed.
- So the execute bit is a rule for `execve` only, not a protection for a
  file you can read. A `noexec` mount goes further and also refuses
  executable `mmap`s of its files, which stops this trick there.
- The loader takes options this way too: `--library-path`, `--preload`,
  `--inhibit-cache`, `--argv0`, `--list`; see `ld.so --help`.

**Remember:** Start the loader with the program as its argument: it maps the file itself, no execute bit needed.
