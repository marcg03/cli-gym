nix path-info -S -f . cli static | sort -k2 -nr > sizes.txt
