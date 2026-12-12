got=$(nix build -f pkgs.nix src 2>&1 | awk '/got:/ {print $2}')
sed -i "s|sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=|$got|" pkgs.nix
