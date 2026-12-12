nix-store --export $(nix-store -qR ./result) > closure.nar
