In `configuration.nix`, make Nix hard-link identical files in the store on every
build, so the store never holds them twice.

(The gym checks this by evaluating `configuration.nix`. Nothing is built or
activated here, so there is no `nixos-rebuild` or `systemctl` to run.)
