sed -i 's|src = ./src;|&\n  hardeningDisable = [ "fortify" ];|' default.nix
nix-build >/dev/null 2>&1
