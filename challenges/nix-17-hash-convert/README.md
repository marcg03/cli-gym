# Answer: Convert an old-style hash

```sh
nix hash convert --hash-algo sha256 --to sri "$(cat old-hash.txt)" > out.txt
```

- One hash, several spellings: nix32 (Nix's base32, old `sha256 =`),
  base16 (hex, `sha256sum`), base64, and SRI (`sha256-<base64>`, the
  modern `hash =`). `--to` picks one; a bare hash needs `--hash-algo`.
- `nix hash file` / `nix hash path` compute hashes of a file or a tree
  (NAR).

**Remember:** `nix hash convert --hash-algo sha256 --to sri`.
