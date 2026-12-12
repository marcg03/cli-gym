sed -i 's|builder = "/bin/sh";|&\n  message = "built by nix";|' default.nix
nix-build >/dev/null 2>&1
