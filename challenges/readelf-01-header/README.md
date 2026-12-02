# Answer: Read a program's ELF header

```sh
readelf -h agent
```

- `-h` shows the ELF header: class (32/64-bit), endianness, type (`EXEC`,
  `DYN` for PIE and libraries, `REL` for `.o`), machine, entry point.

**Remember:** `readelf -h`.
