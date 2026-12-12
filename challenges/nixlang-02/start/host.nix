inputs:
let
  # Bring disko and sops-nix from inputs into scope here, with one inherit.
in
[ disko.name sops-nix.name ]
