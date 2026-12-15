# Answer: Turn a crash address into an offset

```sh
gdb ./walk core        # then: info proc mappings  (first line for walk = load base)
                       #       p/x $pc - BASE
```

- A position-independent executable (PIE, `Type: DYN`) is loaded at a random
  base (ASLR, chosen by the kernel's ELF loader); gdb turns ASLR off, so a
  program it starts loads at `0x555555554000`.
- Addresses in a stripped crash only make sense relative to their module:
  offset = address - base (the mapping with file offset 0). That offset is the
  address in the file's own numbering (`nm`, `objdump -d`, `addr2line -e`).
- `eu-unstrip -n --core core` and `info sharedlibrary` give each module's base
  too.

**Remember:** PIE: offset = `$pc` minus the first mapping of the file (`info proc mappings`).
