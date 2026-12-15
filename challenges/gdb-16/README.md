# Answer: Let a user debug their own processes

```sh
sysctl kernel.yama.ptrace_scope       # 1: only a parent may attach to its children
sysctl -w kernel.yama.ptrace_scope=0  # classic ptrace rules (same user)
```

- Yama is a Linux Security Module (kernel side) that adds restrictions on top
  of the classic ptrace check (same uid, not setuid, or `CAP_SYS_PTRACE`):
  1 = only ancestors may attach, so `gdb ./prog` and `strace cmd` work but
  `gdb -p`/`strace -p` on an unrelated process fail. 2 = only
  `CAP_SYS_PTRACE`. 3 = nobody, and it can't be lowered until reboot.
- A program can opt in to being debugged by one process with
  `prctl(PR_SET_PTRACER, pid)`.
- To keep it after reboot on NixOS: `boot.kernel.sysctl."kernel.yama.ptrace_scope" = 0;`.
  It also governs `/proc/PID/mem` and `process_vm_readv`.

**Remember:** `kernel.yama.ptrace_scope`: 0 classic, 1 descendants only, 2 admin only, 3 nobody.
