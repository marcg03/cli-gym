NetworkManager runs DHCP on this host, but facter also configures DHCP on every
network card it found. In `configuration.nix`, turn off only facter's DHCP part.

(The gym checks this by evaluating `configuration.nix`. Nothing is built or
activated here, so there is no `nixos-rebuild` or `systemctl` to run.)
