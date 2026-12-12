In `configuration.nix`, keep at most 10 generations in the systemd-boot menu.

(The gym checks this by evaluating `configuration.nix`. Nothing is built or
activated here, so there is no `nixos-rebuild` or `systemctl` to run.)
