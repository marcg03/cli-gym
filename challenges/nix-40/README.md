# Answer: Two commands, two versions of one library

`app/version.nix`:

```nix
(builtins.getFlake (toString ./.)).inputs.nixpkgs.legacyPackages.x86_64-linux.tinyfx.version
```

- `<nixpkgs>` is looked up in `NIX_PATH`, here `nixpkgs=flake:nixpkgs`: whatever your registry calls `nixpkgs`. It never looks at the project's `flake.lock`, even for a file next to it.
- See where it leads: `echo $NIX_PATH`, `nix eval --impure --expr '<nixpkgs>'`, `nix registry list`.
- `--inputs-from ./app` makes `nixpkgs` mean the one in `app/flake.lock`. That is where 1.4 came from.
- `getFlake` takes a string, not a path, hence `toString`. The new file reads the same lock as `nix build ./app`, so the two can't drift apart.
- To keep the old shape, only the `<nixpkgs>` changes: `(import (builtins.getFlake (toString ./.)).inputs.nixpkgs { }).tinyfx.version`.
- For one command, without touching the file: `-I nixpkgs=PATH`, or `--impure --inputs-from ./app` in that order, which works because `NIX_PATH` goes through the registry here. `--inputs-from` alone makes `-f` fail with "forbidden in restricted mode".
- Userspace: all of it is Nix. The kernel knows nothing of `NIX_PATH`, a plain environment variable.

**Remember:** `<nixpkgs>` = your machine's nixpkgs (`NIX_PATH`), `flake.lock` = the project's. Nix doesn't warn when they differ.
