sed -i 's|src = ./src;|&\n  nativeBuildInputs = [ pkgs.cmake ];\n  cmakeFlags = [ "-DGREET_LOUD=ON" ];|' default.nix
nix-build >/dev/null 2>&1
