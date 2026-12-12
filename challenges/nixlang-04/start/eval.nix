# Run: nix-instantiate --eval --strict eval.nix
[ (import ./user.nix "marcg") (import ./user.nix "alin") ]
