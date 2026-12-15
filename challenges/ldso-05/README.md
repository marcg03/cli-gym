# Answer: Read what the kernel tells a new program

```sh
LD_SHOW_AUXV=1 ./probe | grep AT_PHNUM
```

- The auxiliary vector sits on the new stack after argv and envp; the
  kernel's ELF loader (`create_elf_tables` in `fs/binfmt_elf.c`) fills it:
  where the program headers are (`AT_PHDR`, `AT_PHNUM`), the entry point
  (`AT_ENTRY`), where it mapped `ld.so` (`AT_BASE`), 16 random bytes
  (`AT_RANDOM`, for the stack canary), the vDSO (`AT_SYSINFO_EHDR`),
  `AT_SECURE`, `AT_HWCAP`, `AT_EXECFN`, page size.
- `ld.so` needs it to find the program it has to link, since the kernel
  mapped both. `getauxval(3)` reads it in C; `/proc/PID/auxv` holds it raw.
- `AT_PHNUM` matches `readelf -h`'s "Number of program headers".

**Remember:** `LD_SHOW_AUXV=1 ./prog`: the auxiliary vector (AT_PHDR, AT_PHNUM, AT_ENTRY, AT_BASE, AT_RANDOM...).
