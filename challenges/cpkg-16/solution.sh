sed -i 's|src = ./src;|&\n  nativeBuildInputs = [ pkgs.autoPatchelfHook ];|' default.nix
nix-build >/dev/null 2>&1
