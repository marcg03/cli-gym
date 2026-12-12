# Answer: Get a core file from a crash

```sh
ulimit -c unlimited
./parse              # Segmentation fault (core dumped)
```

- The soft core size limit of this shell was 0 (set in
  `/etc/security/limits.conf`), so the kernel wrote nothing. Raise it, crash
  again, and the core appears as `core` or `core.PID` in the current folder
  (this machine's `kernel.core_pattern` is plain `core`).
- The shell says "(core dumped)" only when a core was actually written or
  handed to a core handler.

**Remember:** no core: `ulimit -c` is 0; `ulimit -c unlimited`.
