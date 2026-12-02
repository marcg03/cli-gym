d=$(nix-build pkgs.nix -A broken --keep-failed 2>&1 | grep -o 'keeping build directory "[^"]*"' | cut -d'"' -f2)
cp "$d/config.log" out.txt
