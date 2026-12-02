for g in 1 2 3 4; do
  nix-env -p system --set "$(nix-build pkgs.nix -A gen$g --no-out-link 2>/dev/null)" >/dev/null 2>&1
done

  touch -h -d '40 days ago' system-1-link
  touch -h -d '30 days ago' system-2-link
  touch -h -d '20 days ago' system-3-link
  touch -h -d '2 days ago' system-4-link
