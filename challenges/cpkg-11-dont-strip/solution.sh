sed -i 's|src = ./src;|&\n  dontStrip = true;|' default.nix
nix-build >/dev/null 2>&1
