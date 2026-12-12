nix-env -p system --list-generations | awk '{print $1}' > out.txt
