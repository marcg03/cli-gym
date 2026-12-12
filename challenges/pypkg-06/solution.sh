sed -i 's|build-system = \[ pkgs.python3Packages.setuptools \];|&\n  pythonImportsCheck = [ "textstats" ];|' default.nix
nix-build >/dev/null 2>&1
