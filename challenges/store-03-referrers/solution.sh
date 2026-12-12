nix-store -q --referrers "$(nix eval --raw -f pkgs.nix zlib.outPath)" > out.txt
