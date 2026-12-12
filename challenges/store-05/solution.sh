nix-store -q --roots "$(nix path-info -f pkgs.nix openssl)" | awk '{print $1}' | tr -d '"' > out.txt
