# Answer: Bring a script's tools with nix-shell

```sh
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p jq
jq -r '.services[] | select(.enabled) | .name' services.json
```

- nix-shell reads its options from the `#! nix-shell` lines; `-i` names
  the interpreter to run the script with inside the shell (`bash`,
  `python3`...), `-p` the packages from `<nixpkgs>` (`NIX_PATH`).
- This stays the classic form, found in most scripts: the new `#! nix shell`
  needs flakes enabled.
- Add `--pure` to drop your own PATH, `-I nixpkgs=<url>` to pin it.

**Remember:** `#! nix-shell -i bash -p PKGS`.
