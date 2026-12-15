# Answer: Look inside a cached package without fetching it

```sh
nix store ls --store "file://$PWD/cache" -R "$(cat path.txt)" > files.txt
```

- `--store` points any `nix store` command at another store: a binary cache (`file://`, `https://cache.nixos.org`), an `ssh://` machine or a local store root. Nix reads the listing from the cache's NAR (or its `.ls` index) instead of copying the path in.
- `-R` recurses; `-l` adds type, permissions and size like `ls -l`; `-d` lists a directory itself; `--json` for scripts.
- `nix store cat --store URL PATH/share/report-tool/templates/weekly.tmpl` prints one file the same way. On a local path, both work like `ls`/`cat` on the store, and on a `.nar` file there's `nix nar ls` / `nix nar cat`.
- Typical use: check whether a cache's build of a package ships a file (a man page, a plugin) before installing it.
- Userspace: Nix's store layer reads the NAR.

**Remember:** `nix store ls --store URL -R PATH` lists a store path where it lives, a binary cache included, without downloading it; `nix store cat` prints one file.
