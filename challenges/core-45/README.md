# Answer: Find a build ID inside a core's memory

```sh
# 1. NT_FILE: the mapping of .../walk at file offset 0 starts at BASE
# 2. core program headers: the PT_LOAD (type 1) whose p_vaddr (+16) is BASE;
#    its p_offset (+8) is where walk's first page sits in the core
# 3. that page starts with walk's own ELF header: its PT_NOTE segment holds
#    the GNU build ID note (type 3, name "GNU"); desc = the ID bytes
```

- The kernel always dumps the first page of a file-backed mapping that starts
  with an ELF header (`coredump_filter` bit 4, on by default), precisely so
  that tools can read build IDs from a core.
- In the core, `p_vaddr` (+16 in a program header) is the memory address and
  `p_offset` (+8) where its bytes sit in the core file.
- The build ID note: namesz 4 (`GNU\0`), descsz 20 for the default SHA-1
  style ID, type 3 `NT_GNU_BUILD_ID`. `xxd -p` prints its bytes as hex in
  order: that string is the ID.

**Remember:** core NT_FILE -> PT_LOAD at that address -> embedded ELF header -> NT_GNU_BUILD_ID.
