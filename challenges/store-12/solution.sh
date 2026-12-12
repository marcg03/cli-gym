nix path-info -rs ./result | sort -nk2 | tail -n 1 | awk '{print $1}' > out.txt
