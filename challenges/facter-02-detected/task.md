NetworkManager runs DHCP on this host, but facter also configures DHCP on every
network card it found. In `configuration.nix`, turn off only facter's DHCP part.
