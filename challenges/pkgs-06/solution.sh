sed -i 's|callPackage ./tool.nix { }|callPackage ./tool.nix { jq = pkgs.gojq; }|' answer.nix
