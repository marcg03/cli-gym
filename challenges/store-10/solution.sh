p=$(nix path-info -f pkgs.nix old-tool)
rm old/result
nix store delete "$p" >/dev/null 2>&1
