# Answer: Fix a program denied io_uring

```sh
strace ./reader 2>&1 | grep io_uring    # io_uring_setup(8, ...) = -1 EPERM
sysctl kernel.io_uring_disabled         # 2: off for everyone
sysctl -w kernel.io_uring_disabled=0    # 1: only for a group (kernel.io_uring_group)
```

- io_uring is the kernel's fast asynchronous I/O interface (databases, QEMU,
  some runtimes). Hardened systems and container platforms often turn it off,
  because it has had many security holes.
- `strace` shows the system call that fails, which points at the sysctl.

**Remember:** "Operation not permitted" as root: `strace` for the call, then look
for a sysctl.
