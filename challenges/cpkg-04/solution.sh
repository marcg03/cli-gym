sed -i 's|src = ./src;|&\n  buildInputs = [ pkgs.zlib ];|' default.nix
nix-build >/dev/null 2>&1
