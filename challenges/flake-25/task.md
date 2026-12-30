The overlay in `site` works for everyone who uses it, but
`nix flake check ./site` fails on it. Fix site/flake.nix so the check passes
without warnings and the overlay does the same as before.
