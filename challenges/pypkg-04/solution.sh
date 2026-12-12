sed -i 's|build-system = \[ pkgs.python3Packages.setuptools \];|&\n  nativeCheckInputs = [ pkgs.python3Packages.pytestCheckHook ];|' default.nix
nix-build >/dev/null 2>&1
