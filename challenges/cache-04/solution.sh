h=$(nix eval --raw -f pkgs.nix app.outPath | cut -c12-43)
sed -n 's/^NarHash: //p' cache/$h.narinfo > out.txt
