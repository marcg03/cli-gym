nix copy --no-check-sigs --from "file://$PWD/cache" "$(nix eval --raw -f pkgs.nix app.outPath)" >/dev/null 2>&1
