mkdir -p ~/.config/nix
echo "extra-substituters = file://$PWD/cache" >> ~/.config/nix/nix.conf
echo "extra-trusted-public-keys = $(cat cache.pub)" >> ~/.config/nix/nix.conf
nix-build pkgs.nix -A app >/dev/null 2>&1
