sed -i 's|    tool.url = "path:./tool";|&\n    tool.inputs.lib.follows = "lib";|' flake.nix
