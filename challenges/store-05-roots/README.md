# Answer: Find what keeps a package alive

```sh
nix-store -q --roots "$(nix path-info -f pkgs.nix openssl)" | awk '{print $1}' | tr -d '"' > out.txt
```

- It prints each root that reaches the path, here `/root/web/result -> ...-app`:
  the result link of app, which needs curl, which needs openssl.
- Roots are result links, profiles (your generations), and paths open by
  running processes. `nix-store --gc --print-roots` lists them all.
- This stays legacy: the new CLI has no command for roots.

**Remember:** `nix-store -q --roots` = why GC won't delete it.
