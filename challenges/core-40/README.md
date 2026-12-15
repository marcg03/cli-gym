# Answer: Find the module and offset of a crash without a debugger

```sh
eu-readelf -n core | grep rip          # crash address
eu-unstrip -n --core core              # each module: base+size, build ID, path
# or the mapped files from: readelf -n core (NT_FILE)
printf '0x%x\n' $((RIP - BASE))
```

- `eu-unstrip -n --core` prints one line per module: `base+size buildid@addr
  file debugfile name`. The module whose range holds the crash address is the
  one that crashed; here libc, called with a NULL pointer.
- The `NT_FILE` note (`readelf -n core`) has the same information per
  mapping: start, end, file offset, path. A module's base is the start of its
  mapping at file offset 0.
- That offset is what `addr2line -e`, `nm` and `objdump -d` of that module
  understand.

**Remember:** rip from `eu-readelf -n`, module bases from `eu-unstrip -n --core`, offset = rip - base.
