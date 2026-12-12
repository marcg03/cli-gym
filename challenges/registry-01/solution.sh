nix registry list | awk '$2 == "flake:nixpkgs" {print $3}' > out.txt
