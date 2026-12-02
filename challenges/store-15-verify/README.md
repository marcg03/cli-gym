# Answer: Find a corrupted store path

```sh
nix store verify -r ./result
```

- It hashes each path and compares with the hash recorded when it was added:
  `path '/nix/store/...-zlib-1.3' was modified!`. `nix store verify --all`
  checks the whole store (slow); `nix-store --verify --check-contents` is the
  old form.
- Causes in real life: a failing disk, a crash during a write, someone running
  `chmod` or an editor in /nix/store.

**Remember:** `nix store verify` = are the files still what Nix built?
