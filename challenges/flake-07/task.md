`nix eval --raw ./site#text` fails because `site/motd-src` has no flake.nix.
Fix site/flake.nix so it takes motd-src as plain files.

