sed -i 's|src = ./src;|&\n  hardeningDisable = [ "format" ];|' default.nix
nix-build >/dev/null 2>&1
