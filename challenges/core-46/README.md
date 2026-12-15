# Answer: Name a crashing function from raw bytes alone

```sh
# 1. core: rip (NT_PRSTATUS), walk's base (NT_FILE), walk's build ID (its first page)
# 2. offset = rip - base; debug file = debug/.build-id/xx/rest.debug
# 3. debug file section headers (e_shoff 0x28, e_shnum 0x3c, 64 bytes each):
#    the SHT_SYMTAB one (sh_type 2 at +4): sh_offset +24, sh_size +32, sh_link +40
#    = index of its string table
# 4. symbols, 24 bytes each: st_name (4) st_info (1) st_other (1) st_shndx (2)
#    st_value (8) st_size (8); the FUNC (st_info & 15 == 2) with
#    value <= offset < value + size; its name is at strtab + st_name
```

- This is what gdb, `eu-stack` and `addr2line -f` do for a function name:
  load base from the mappings, build ID to find the file, then a symbol whose
  `[value, value + size)` holds the offset. Line numbers need the DWARF line
  program (`.debug_line`), a small bytecode machine: that's where tools earn
  their keep.
- `.symtab` survives in `objcopy --only-keep-debug` files; a stripped binary
  has only `.dynsym` (exported symbols), so its own static functions have no
  names at all.
- The ELF structures are in `elf.h` (`Elf64_Ehdr`, `Elf64_Phdr`,
  `Elf64_Shdr`, `Elf64_Sym`, `Elf64_Nhdr`) and the man page `elf(5)`.

**Remember:** rip, base and build ID from the core; offset into the debug file's .symtab; name from .strtab.
