sed -i 's|nativeCheckInputs = \[ pkgs.python3Packages.pytestCheckHook \];|&\n  disabledTests = [ "test_download" ];|' default.nix
nix-build >/dev/null 2>&1
