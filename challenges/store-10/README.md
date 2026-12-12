# Answer: Delete one path

```sh
p=$(nix path-info -f pkgs.nix old-tool)
nix store delete "$p"            # refuses: it is still alive
nix-store -q --roots "$p"        # old/result
rm old/result
nix store delete "$p"
```

- `nix store delete` (`nix-store --delete`) deletes only paths nothing keeps
  alive; the error says to look at `--roots` and `--referrers`.

**Remember:** "still alive" = find the root, remove it, delete again.
