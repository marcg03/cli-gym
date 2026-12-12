sed -i 's|^      devShells\..{system} = {|&\n        docs = shell "docs" { DOCS_PORT = "4000"; };|' site/flake.nix
