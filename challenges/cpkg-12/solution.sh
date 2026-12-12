sed -i 's|src = ./src;|&\n  separateDebugInfo = true;|' default.nix
nix-build -A all >/dev/null 2>&1
