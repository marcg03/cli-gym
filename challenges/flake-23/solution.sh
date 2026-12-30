sed -i -e '/^        games = {/,/^        };/d' \
  -e 's|^      packages\.\${system} = {|      legacyPackages.${system}.games = {\n        chess = drv "chess-1.4";\n        go = drv "go-0.9";\n      };\n&|' site/flake.nix
