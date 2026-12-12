# Answer: Fix a build that reads a file outside the store

```sh
# in build.nix, make the file an input:
#   conf = /srv/gym.conf;      # a path: copied into the store
#   args = [ "-c" "read -r line < $conf && echo \"$line\" > $out" ];
nix build -f build.nix
```

- The sandbox shows only store paths the derivation depends on. A path
  literal in a derivation attribute is copied into the store and its store path
  passed in (`$conf`), so the build sees it and is rebuilt when it changes.

**Remember:** Files a build reads must be inputs: path literals land in the store.
