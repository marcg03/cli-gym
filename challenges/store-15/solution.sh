nix store verify -r ./result 2>&1 | grep -o "path '[^']*' was modified" | cut -d"'" -f2 > out.txt
