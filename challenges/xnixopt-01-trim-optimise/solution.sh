sed -i 's|  system.stateVersion|  services.fstrim = { enable = true; interval = "Sun 03:00"; };\n  nix.optimise = { automatic = true; dates = [ "Sun 03:00" ]; };\n&|' configuration.nix
