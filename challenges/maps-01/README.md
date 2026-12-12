# Answer: List the libraries a process has loaded

```sh
cat /proc/<PID>/maps
# 7f3c1a000000-7f3c1a028000 r--p 00000000 00:1f 1234   /nix/store/...-glibc/lib/libc.so.6
# 7ffd5e3f0000-7ffd5e411000 rw-p 00000000 00:00 0      [stack]
pmap <PID>
```

- One line per mapping: address range, permissions (r w x, p private or s
  shared), file offset, device, inode, path. `[heap]`, `[stack]` and `[vdso]`
  are special; no path means anonymous memory.
- A library shows several lines: its code (`r-xp`), read-only data and data.
- Linux only.

**Remember:** `/proc/PID/maps`, or `pmap PID`.
