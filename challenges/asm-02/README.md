# Answer: Change a system call

```asm
mov $60, %rax    # exit
mov $7, %rdi     # status
syscall
```

- x86-64 Linux system calls: number in `rax`, arguments in `rdi`, `rsi`, `rdx`,
  `r10`, `r8`, `r9`, then `syscall`. 1 is write, 60 is exit.

**Remember:** syscall number in rax, arguments from rdi.
