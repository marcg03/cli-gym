for g in 1 2 3 4; do
  nix-env -p system --set "$(nix-build pkgs.nix -A gen$g --no-out-link 2>/dev/null)" >/dev/null 2>&1
done
nix-collect-garbage >/dev/null 2>&1
