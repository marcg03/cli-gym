sed -i 's|makeFlags = \[ "PREFIX=$(out)" \];|&\n  postInstall = "install -Dm644 hello.1 $out/share/man/man1/hello.1";|' default.nix
nix-build >/dev/null 2>&1
