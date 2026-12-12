`nix eval .#version` fails: `tool` has an input you don't have and don't need.
In `flake.nix` (not in `tool/`), drop that input of `tool`.
