nix path-info -S ./result | awk '{print $2}' > out.txt
