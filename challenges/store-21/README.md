# Answer: Copy a closure to a binary cache

```sh
nix copy --to "file://$PWD/cache" ./result
```

- A binary cache is just files: a `.narinfo` per path and the compressed NARs.
  Serve the folder over HTTP (or S3) and other machines can substitute from it.
- `nix copy` always copies the whole closure. `--to ssh://host` copies to
  another machine's store instead.

**Remember:** `nix copy --to file://<dir>` = make a cache.
