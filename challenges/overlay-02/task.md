`nix-instantiate --eval --strict eval.nix` fails with infinite recursion. Fix
`overlay.nix` so `hello` is nixpkgs' hello with its tests turned off.
