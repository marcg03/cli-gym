In `configuration.nix`, make the system collect garbage automatically every
week, deleting generations older than 14 days.

(The gym checks this by evaluating `configuration.nix`. Nothing is built or
activated here, so there is no `nixos-rebuild` or `systemctl` to run.)
