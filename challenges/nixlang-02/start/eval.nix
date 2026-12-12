# Run: nix-instantiate --eval --strict eval.nix
import ./host.nix {
  disko = { name = "disko"; };
  sops-nix = { name = "sops-nix"; };
  impermanence = { name = "impermanence"; };
}
