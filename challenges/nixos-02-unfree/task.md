Both `unrar` and `rar` are unfree. In `configuration.nix`, allow `unrar` by name
with `nixpkgs.config.allowUnfreePredicate`, and nothing else.
