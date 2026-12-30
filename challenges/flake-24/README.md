# Answer: Read an output hidden behind a package

```sh
nix eval --raw ./site#.motd > out.txt
```

- For `./site#motd`, Nix tries `packages.<system>.motd`, then
  `legacyPackages.<system>.motd`, then plain `motd`, and takes the first that
  exists. So the package hides the top-level output.
- A leading dot after `#` turns the guessing off: what follows is the exact
  path from the flake's outputs.
- A path that is already complete, such as
  `./site#packages.x86_64-linux.motd`, works without the dot, because the first
  two guesses find nothing.

**Remember:** `flake#.path` = exactly this path, no guessing.
