# Answer: Decode the crash address from a core's bytes

```sh
le() { echo $((16#$(xxd -s "$2" -l "$3" -e -g "$3" "$1" | awk '{print $2}'))); }
phoff=$(le core 0x20 8); phnum=$(le core 0x38 2)   # ELF header
# each program header is 56 bytes: type (4) at +0, offset (8) at +8, filesz (8) at +32
# the PT_NOTE one (type 4) points at the notes; each note is
#   namesz (4) descsz (4) type (4) name (padded to 4) desc (padded to 4)
# NT_PRSTATUS (type 1): registers start 112 bytes into desc; rip is register 16
```

- `xxd -s OFF -l 8 -e -g 8 core` prints 8 bytes at OFF as one little-endian
  number. Offsets used: ELF header `e_phoff` at 0x20 (8 bytes), `e_phnum` at
  0x38 (2); program header `p_type` +0, `p_offset` +8, `p_filesz` +32.
- `struct elf_prstatus` (kernel, `include/linux/elfcore.h`): siginfo 12,
  `pr_cursig` 2 (the signal, at +12) and padding, `pr_sigpend`/`pr_sighold` 8
  each, pid/ppid/pgrp/sid 4 each, 4 timevals of 16: 112 bytes, then `pr_reg`.
- `pr_reg` is `struct user_regs_struct` (`sys/user.h`): r15 r14 r13 r12 rbp
  rbx r11 r10 r9 r8 rax rcx rdx rsi rdi orig_rax rip cs eflags rsp ss...: rip is
  index 16, rsp 19.
- The kernel writes these structures in `fs/binfmt_elf.c`
  (`elf_core_dump`); gdb's own cores use the same layout.

**Remember:** ELF header -> PT_NOTE -> NT_PRSTATUS -> desc + 112 + 16*8 = rip.
