# Answer: Run a binary built for another distribution

```sh
readelf -l tool | grep interpreter    # /lib64/ld-linux-x86-64.so.2: missing here
patchelf --set-interpreter "$(patchelf --print-interpreter "$(command -v ls)")" tool
```

- A dynamic program names its loader (the ELF interpreter). If that path
  doesn't exist, the kernel reports ENOENT for a file you can see. NixOS has no
  `/lib64/ld-linux...`: patch the interpreter, or use `nix-ld`, `steam-run`, or
  `buildFHSEnv`.

**Remember:** "No such file" on an existing binary = missing interpreter.
