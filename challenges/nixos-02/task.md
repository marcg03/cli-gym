Both `unrar` and `rar` are unfree. In `configuration.nix`, allow `unrar` by name
with `nixpkgs.config.allowUnfreePredicate`, and nothing else.

(The gym checks this by evaluating `configuration.nix`. Nothing is built or
activated here, so there is no `nixos-rebuild` or `systemctl` to run.)
