chmod +x enabled.sh
# The gym has no network: point the registry's nixpkgs at the gym's own, as
# NixOS pins it for you (nix.registry). The tools the scripts need are in the
# store, as if Nix had fetched them, but not on PATH.
nix registry add nixpkgs "path:$(nix eval --impure --raw --expr 'toString <nixpkgs>')" 2>/dev/null
