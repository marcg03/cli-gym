sed -i 's|    tool.url = "path:./tool";|&\n    tool.inputs.testdata.follows = "";|' flake.nix
