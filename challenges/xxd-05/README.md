# Answer: Read a number stored in a binary header

```sh
printf '%d\n' 0x$(xxd -e -s 8 -l 4 events.dat | awk '{print $2}') > out.txt
```

- `xxd -s 8 -l 4 events.dat` shows `a086 0100`: bytes a0 86 01 00 in file order. Little-endian means the lowest byte comes first, so the value is 0x000186a0 = 100000. Reading `a0860100` as one number gives 2693136640.
- `-e` dumps little-endian groups (4 bytes by default, `-g` to change), already reversed: `000186a0`. It ignores the host's byte order.
- `-g 1` shows one byte per group, the clearest view of file order.
- `od -An -t u4 -j 8 -N 4 events.dat` decodes it too, but in the host's byte order (little on x86, wrong on a big-endian machine).
- Byte order is a property of the CPU and of the file format; an ELF file states its own at offset 5 (EI_DATA: 1 little, 2 big).

**Remember:** xxd prints bytes in file order; a little-endian number reads backwards there. `xxd -e` groups and reverses them into the value.
