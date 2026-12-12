# Run: nix-instantiate --eval --strict eval.nix
import ./host.nix {
  disko = { module = "disko"; };
  sops-nix = { module = "sops-nix"; };
  impermanence = { module = "impermanence"; };
}
