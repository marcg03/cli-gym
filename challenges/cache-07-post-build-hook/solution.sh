mkdir -p ~/.config/nix
printf '#!/bin/sh\nexec nix copy --to "file://%s/cache" $OUT_PATHS\n' "$PWD" > ~/push.sh
chmod +x ~/push.sh
echo "post-build-hook = $HOME/push.sh" >> ~/.config/nix/nix.conf
nix-build pkgs.nix -A tools >/dev/null 2>&1
