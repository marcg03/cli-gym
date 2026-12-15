# Answer: Find where a function sits in the file

```sh
nm gate | grep check_license          # its address, like 0x401136
readelf -lW gate                      # LOAD lines: Offset VirtAddr ... MemSiz
printf '0x%x\n' $((ADDRESS - VIRTADDR + OFFSET))
```

- Program headers map file ranges to memory: a `LOAD` segment says "file
  bytes from `p_offset` go at `p_vaddr`". The kernel's ELF loader
  (`fs/binfmt_elf.c`) mmaps them that way.
- `nm` and `objdump -d` print addresses; `dd seek=` and `xxd -s` need file
  offsets: convert with the segment that holds the address. Section headers
  (`readelf -S`: Address and Off) give the same mapping per section.
- In a small PIE the two are often equal, which hides the conversion;
  `-no-pie` code starts at `0x400000`, so it shows.

**Remember:** file offset = address - p_vaddr + p_offset of the LOAD segment holding it.
