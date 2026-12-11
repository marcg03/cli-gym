# Answer: Forbid writable executable memory

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   MemoryDenyWriteExecute=yes
systemctl restart app
```

- Blocks the usual way to inject and run code. It breaks JIT compilers (Java,
  Node.js, LuaJIT, some Python packages).

**Remember:** `MemoryDenyWriteExecute=yes` (not for JITs).
