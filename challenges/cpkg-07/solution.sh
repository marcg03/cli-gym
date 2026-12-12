sed -i 's|makeFlags = \[ "PREFIX=$(out)" \];|&\n  doCheck = true;|' default.nix
nix-build >/dev/null 2>&1
