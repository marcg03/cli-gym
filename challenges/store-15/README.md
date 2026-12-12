# Answer: Find a corrupted store path

```sh
nix store verify -r ./result 2>&1 | grep -o "path '[^']*' was modified" | cut -d"'" -f2 > out.txt
```

- It hashes each path and compares with the hash recorded when it was added:
  `path '/nix/store/...-zlib-1.3' was modified!`. `nix store verify --all`
  checks the whole store (slow); `nix-store --verify --check-contents` is the
  old form.
- Causes in real life: a failing disk, a crash during a write, someone running
  `chmod` or an editor in /nix/store.

**Remember:** `nix store verify` = are the files still what Nix built?
