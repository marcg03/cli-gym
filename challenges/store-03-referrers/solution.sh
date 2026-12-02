nix-store -q --referrers "$(nix path-info -f pkgs.nix zlib)" > out.txt
