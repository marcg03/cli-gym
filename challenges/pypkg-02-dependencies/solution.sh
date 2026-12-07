sed -i 's|build-system = \[ pkgs.python3Packages.setuptools \];|&\n  dependencies = [ pkgs.python3Packages.requests ];|' default.nix
nix-build >/dev/null 2>&1
