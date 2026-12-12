sed -i 's|buildInputs = \[ pkgs.zlib \];|&\n  nativeBuildInputs = [ pkgs.pkg-config ];|' default.nix
nix-build >/dev/null 2>&1
