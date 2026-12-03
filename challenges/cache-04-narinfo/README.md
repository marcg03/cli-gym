# Answer: Read a narinfo

```sh
h=$(nix eval --raw -f pkgs.nix app.outPath | cut -c12-43)   # the hash part
sed -n 's/^NarHash: //p' cache/$h.narinfo > out.txt
```

- A cache serves `<hash>.narinfo` per path: StorePath, URL (the compressed
  NAR), Compression, FileHash, NarHash, NarSize, References, Deriver, Sig.
- The same works on cache.nixos.org:
  `curl https://cache.nixos.org/<hash>.narinfo`.

**Remember:** `<cache>/<hash>.narinfo` describes one path.
