sed -i 's|^      packages\..{system}\.tidy = |      formatter.${system} = self.packages.${system}.tidy;\n&|' site/flake.nix
cd site && nix fmt
