sed -i 's|  system.stateVersion = "26.05";|  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "unrar" ];\n&|' configuration.nix
