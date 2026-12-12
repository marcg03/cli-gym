sed -i 's|^      apps\..{system} = {|&\n        default = { type = "app"; program = "${self.packages.${system}.hello}/bin/hello"; };|' site/flake.nix
