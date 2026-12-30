The flake in `site` has a package named `motd` and also a top-level output
named `motd`, which is a text. `nix eval --raw ./site#motd` prints a store path.

Save the text to `out.txt`, without editing the flake.
