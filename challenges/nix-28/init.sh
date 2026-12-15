p=$(nix build -f tool.nix --no-link --print-out-paths 2>/dev/null)
nix copy --to "file://$PWD/cache" "$p" 2>/dev/null
nix store delete "$p" >/dev/null 2>&1
echo "$p" > path.txt
rm tool.nix
