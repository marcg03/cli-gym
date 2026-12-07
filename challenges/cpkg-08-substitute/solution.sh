sed -i 's|src = ./src;|&\n  postPatch = "substituteInPlace motd.c --replace-fail /usr/share/motd $out/share/motd";|' default.nix
nix-build >/dev/null 2>&1
