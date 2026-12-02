# Answer: Repair a corrupted store path

```sh
nix-store --repair-path "$(nix path-info -f pkgs.nix zlib)"
```

- It fetches the path again from a binary cache, or rebuilds it as here, and
  replaces the damaged copy. `nix store repair <path>` is the new form;
  `nix-store --verify --check-contents --repair` repairs everything it finds.
- A plain rebuild won't do it: Nix sees the path is valid and does nothing.

**Remember:** corrupted path = `nix-store --repair-path`.
