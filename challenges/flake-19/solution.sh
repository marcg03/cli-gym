sed -i 's|^      packages\..{system} = {|&\n        default = self.packages.${system}.tool;|' site/flake.nix
