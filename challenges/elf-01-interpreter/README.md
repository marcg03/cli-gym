# Answer: Find a program's loader

```sh
file report                       # ... interpreter /nix/store/...-glibc-.../ld-linux-x86-64.so.2
readelf -l report | grep interpreter
patchelf --print-interpreter report
```

- A dynamically linked program names the loader that starts it: `ld-linux`, which
  maps the program and its libraries, then jumps to it.
- On most distros it is `/lib64/ld-linux-x86-64.so.2`. NixOS uses one in the store.

**Remember:** `file` or `readelf -l` show the interpreter.
