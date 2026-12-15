# Answer: Find which compiler built a binary

```sh
readelf -p .comment app
```

- `-p` (`--string-dump`) prints a section's strings, `-x` (`--hex-dump`) its
  bytes, `-R` the bytes after relocation. Sections by name or number.
- `.comment` collects one line per compiler or linker that touched the file
  (GCC, clang, `Linker: LLD`): cheap provenance, and `strip` keeps it unless
  `-R .comment`.

**Remember:** `readelf -p SECTION`: dump a section as strings; `.comment` holds the compiler version.
