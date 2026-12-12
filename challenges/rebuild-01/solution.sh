sed -i 's|  system.stateVersion|  nix.gc = { automatic = true; dates = "weekly"; options = "--delete-older-than 14d"; };\n&|' configuration.nix
