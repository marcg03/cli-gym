sed -i 's|inherit (inputs) disko sops impermanence;|inherit (inputs) disko sops-nix impermanence;|; s|sops.module|sops-nix.module|' host.nix
