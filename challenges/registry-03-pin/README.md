# Answer: Pin a flake name

```sh
nix registry pin tools
```

- It replaces the entry with a locked one: the same flake plus its current
  `rev` and `narHash`. New commits no longer change what `tools#` means.
- Typical use: `nix registry pin nixpkgs` so `nix run nixpkgs#...` stops
  downloading a new nixpkgs every time. On NixOS, pinning the system registry
  to your flake's input does it for good.

**Remember:** `nix registry pin <name>` = lock it to now.
