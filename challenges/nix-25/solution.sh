sh gen-pkgs.sh | nix eval --raw -f - zlib.outPath > out.txt
